import 'dart:async';
import 'dart:math' as math;

import 'package:cuackdra_client/cuackdra_client.dart' as cuackdra;
import 'package:google_sign_in/google_sign_in.dart';
import 'package:serverpod_auth_core_flutter/serverpod_auth_core_flutter.dart'
    hide UserProfile;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    show EmailAccountLoginException, EmailAccountRequestException;
import 'package:serverpod_flutter/serverpod_flutter.dart';

import '../../../domain/cart_domain.dart';
import '../../../domain/password_change_exception.dart';
import '../../../domain/home_domain.dart';
import '../../../domain/order_domain.dart';
import '../../../domain/pdp_domain.dart';
import '../../../domain/product.dart';
import '../../../domain/profile_domain.dart';
import '../../../domain/search_domain.dart';
import '../../../domain/session_required_exception.dart';
import '../../../domain/store_event.dart';
import '../../../core/config/demo_account.dart';
import '../../../core/session/guest_cart_id.dart';
import '../../../core/utils/server_asset.dart';
import '../../mock_data.dart';
import '../app_repository.dart';

/// Implementación real (Fase 4): consume el backend Serverpod vía
/// `cuackdra_client`. Se construye con [RemoteAppRepository.initialize] desde
/// `main()` (modo `--dart-define=MOCK=false`).
class RemoteAppRepository implements AppRepository {
  RemoteAppRepository._(
    this._client,
    this._authSessionManager,
    this._guestCartId,
  );

  final cuackdra.Client _client;
  final FlutterAuthSessionManager _authSessionManager;
  GuestCartId _guestCartId;

  /// Petición `getCart` en vuelo para el carrito de invitado: las llamadas
  /// concurrentes comparten la misma futura por [anonymousId] para no lanzar
  /// resoluciones/creaciones paralelas del mismo carrito en el servidor.
  Future<cuackdra.CartView>? _inflightGuestCart;
  String? _inflightGuestCartId;

  final StreamController<bool> _authController =
      StreamController<bool>.broadcast();

  /// Bandera de sesión "pendiente de confirmar": la señal `true` no se emite
  /// hasta que el carrito de invitado esté migrado, para que los providers que
  /// observan [authStateChanges] recarguen con el carrito ya fusionado.
  bool _authEmitPending = false;

  /// Redifusión de los eventos del servidor hacia la app (broadcast para que
  /// la capa de presentación pueda suscribirse sin reabrir streams).
  final StreamController<StoreEvent> _storeEventsController =
      StreamController<StoreEvent>.broadcast();

  /// Canal público de catálogo (siempre activo, no requiere sesión). Se
  /// suscribe en [initialize] y vive mientras el client; el repositorio es de
  /// vida completa, así que la suscripción no necesita cancelación explícita.
  ///
  /// Canal del usuario actual (favoritos/pedidos propios): solo con sesión.
  StreamSubscription<cuackdra.StoreUpdate>? _userEventsSub;
  StreamSubscription<cuackdra.StoreUpdate>? _catalogEventsSub;
  Timer? _catalogRetryTimer;
  Timer? _userRetryTimer;
  int _catalogRetryAttempt = 0;
  int _userRetryAttempt = 0;

  /// Backoff compartido por las suscripciones de eventos: 1, 2, 4… hasta 30 s.
  Duration _retryDelay(int attempt) =>
      Duration(seconds: math.min(30, 1 << math.min(attempt, 5)));

  /// Construye el client junto con el gestor de sesión Flutter, lo conecta al
  /// servidor configurado y restaura la sesión persistida.
  static Future<RemoteAppRepository> initialize() async {
    final serverUrl = await getServerUrl();
    final authSessionManager = FlutterAuthSessionManager();
    final client = cuackdra.Client(serverUrl);
    client.authSessionManager = authSessionManager;
    final connectivityMonitor = FlutterConnectivityMonitor();
    client.connectivityMonitor = connectivityMonitor;

    final guestCartId = await GuestCartId.load();
    final repository = RemoteAppRepository._(
      client,
      authSessionManager,
      guestCartId,
    );
    authSessionManager.authInfoListenable.addListener(() {
      repository._onAuthSessionChanged();
    });

    // Canal público de catálogo: una sola suscripción para toda la vida del
    // repositorio, con reconexión si la red se cae. No depende de la sesión.
    repository._connectCatalog();

    // Restaura y valida la sesión persistida (best-effort: sin red devuelve
    // false sin expulsar al usuario).
    await authSessionManager.initialize();
    repository._syncUserEventsSubscription();
    await repository._flushAuthEmit();
    return repository;
  }

  /// Reacciona a los cambios del session manager. La señal `true` queda
  /// retenida hasta que [flushAuthEmit] la confirme (tras migrar el carrito);
  /// la señal `false` (logout) se emite de inmediato.
  void _onAuthSessionChanged() {
    if (_authSessionManager.isAuthenticated) {
      _authEmitPending = true;
    } else {
      _authEmitPending = false;
      _authController.add(false);
    }
    _syncUserEventsSubscription();
  }

  /// Abre la suscripción al catálogo público y la mantiene viva. Un error o
  /// cierre del stream agenda un reintento con backoff exponencial.
  void _connectCatalog() {
    if (_catalogEventsSub != null) return;
    _catalogRetryTimer?.cancel();
    _catalogRetryTimer = null;
    try {
      _catalogEventsSub = _client.storeEvents.watchCatalog().listen(
        (update) {
          _catalogRetryAttempt = 0;
          _publishStoreUpdate(update);
        },
        onError: (_) => _scheduleCatalogReconnect(),
        onDone: _scheduleCatalogReconnect,
        cancelOnError: true,
      );
    } catch (_) {
      _scheduleCatalogReconnect();
    }
  }

  void _scheduleCatalogReconnect() {
    _catalogEventsSub?.cancel();
    _catalogEventsSub = null;
    if (_catalogRetryTimer != null) return;
    final delay = _retryDelay(_catalogRetryAttempt);
    _catalogRetryAttempt++;
    _catalogRetryTimer = Timer(delay, () {
      _catalogRetryTimer = null;
      _connectCatalog();
    });
  }

  /// Mantiene la suscripción al canal del usuario alineada con la sesión: se
  /// abre cuando hay sesión y se cierra cuando no. Idempotente.
  void _syncUserEventsSubscription() {
    final authenticated = _authSessionManager.isAuthenticated;
    if (authenticated) {
      _connectUserEvents();
    } else {
      _userRetryTimer?.cancel();
      _userRetryTimer = null;
      _userRetryAttempt = 0;
      _userEventsSub?.cancel();
      _userEventsSub = null;
    }
  }

  void _connectUserEvents() {
    if (!_authSessionManager.isAuthenticated || _userEventsSub != null) return;
    _userRetryTimer?.cancel();
    _userRetryTimer = null;
    try {
      _userEventsSub = _client.storeEvents.watchMyUpdates().listen(
        (update) {
          _userRetryAttempt = 0;
          _publishStoreUpdate(update);
        },
        onError: (_) => _scheduleUserReconnect(),
        onDone: _scheduleUserReconnect,
        cancelOnError: true,
      );
    } catch (_) {
      _scheduleUserReconnect();
    }
  }

  void _scheduleUserReconnect() {
    _userEventsSub?.cancel();
    _userEventsSub = null;
    if (!_authSessionManager.isAuthenticated || _userRetryTimer != null) {
      return;
    }
    final delay = _retryDelay(_userRetryAttempt);
    _userRetryAttempt++;
    _userRetryTimer = Timer(delay, () {
      _userRetryTimer = null;
      _connectUserEvents();
    });
  }

  /// Traduce un `StoreUpdate` del client al modelo de dominio y lo difunde.
  void _publishStoreUpdate(cuackdra.StoreUpdate update) {
    _storeEventsController.add(storeUpdateToEvent(update));
  }

  /// Confirma una señal de sesión `true` pendiente. La llama el flujo de login
  /// después de [mergeGuestCart].
  Future<void> _flushAuthEmit() async {
    if (_authEmitPending) {
      _authEmitPending = false;
      _authController.add(true);
    }
  }

  cuackdra.Client get client => _client;

  @override
  bool get isAuthenticated => _authSessionManager.isAuthenticated;

  @override
  Stream<bool> get authStateChanges => _authController.stream;

  @override
  Stream<StoreEvent> get storeEvents => _storeEventsController.stream;

  @override
  Future<void> signInAsGuest() async {
    // En modo real "Invitado" entra en la cuenta demo sembrada por
    // `admin.seed()` con datos inventados, migrando el carrito del UUID.
    // Las credenciales llegan por --dart-define; nunca van en el bundle.
    if (!DemoAccount.isConfigured) {
      throw StateError(
        'El acceso de invitado no está configurado en esta build. '
        'Compila con --dart-define=DEMO_EMAIL=... --dart-define=DEMO_PASSWORD=...',
      );
    }
    final success = await login(DemoAccount.email, DemoAccount.password);
    if (!success) {
      throw StateError(
        'Cuenta demo no disponible: ejecuta la tarea de seed en el servidor.',
      );
    }
  }

  @override
  Future<void> signInWithGoogle() async {
    final account = await GoogleSignIn.instance.authenticate();
    final idToken = account.authentication.idToken;
    if (idToken == null) throw Exception('No se obtuvo ID token de Google');

    final authSuccess = await _client.googleIdp.login(
      idToken: idToken,
      accessToken: null,
    );
    await _client.auth.updateSignedInUser(authSuccess);
    await _mergeGuestCart();
    await _flushAuthEmit();
  }

  @override
  Future<void> signOut() async {
    // Renueva el UUID anónimo ANTES de revocar la sesión: cuando el session
    // manager emita `false`, los providers recargarán con el carrito de
    // invitado ya renovado (el anterior quedó huérfano tras el merge).
    _guestCartId = await GuestCartId.reset();
    await _client.auth.signOutDevice();
  }

  @override
  Future<bool> login(String email, String password) async {
    final authSuccess = await _client.cuackAuth.login(
      email: email,
      password: password,
    );
    await _client.auth.updateSignedInUser(authSuccess);
    _syncUserEventsSubscription();
    final isNowAuthenticated = _authSessionManager.isAuthenticated;
    if (isNowAuthenticated) {
      await _mergeGuestCart();
      await _flushAuthEmit();
    }
    return isNowAuthenticated;
  }

  @override
  Future<String> register({
    required String email,
    required String password,
    required String name,
  }) async {
    return await _client.cuackAuth.register(
      email: email,
      password: password,
      name: name,
    );
  }

  @override
  Future<bool> finishRegistration({
    required String registerToken,
    required String code,
  }) async {
    final verificationToken = await _client.cuackAuth.verifyRegistrationCode(
      registerToken: registerToken,
      code: code,
    );
    // El servidor fija la sesión internamente; el caller aplica la clave de
    // auth que viaja en la respuesta.
    await _client.cuackAuth.completeRegistration(
      registerToken: registerToken,
      verificationToken: verificationToken,
    );
    _syncUserEventsSubscription();
    if (isAuthenticated) {
      await _mergeGuestCart();
      await _flushAuthEmit();
    }
    return isAuthenticated;
  }

  @override
  Future<void> resendRegistrationCode({required String registerToken}) async {
    await _client.cuackAuth.resendRegistrationCode(
      registerToken: registerToken,
    );
  }

  /// Migra el carrito anónimo (UUID local) al del usuario recién autenticado.
  /// Best-effort: si no hay carrito anónimo, el servidor lo ignora.
  Future<void> _mergeGuestCart() async {
    if (!isAuthenticated) return;
    try {
      await _client.cart.mergeGuestCart(anonymousId: _guestCartId.id);
    } catch (_) {
      // No bloqueamos el login si la migración falla.
    }
  }

  /// Recupera (creándolo si hace falta) el carrito de invitado actual. Dedup
  /// en vuelo: mientras una resolución para el mismo id siga pendiente, las
  /// llamadas concurrentes reutilizan la misma petición en lugar de que varias
  /// `getCart` paralelas compitan por el mismo `INSERT` en el servidor.
  Future<cuackdra.CartView> _getGuestCart() {
    final id = _guestCartId.id;
    final inflight = _inflightGuestCart;
    if (inflight != null && _inflightGuestCartId == id) return inflight;

    final future = _client.cart.getCart(anonymousId: id);
    _inflightGuestCart = future;
    _inflightGuestCartId = id;
    future.whenComplete(() {
      if (_inflightGuestCart == future) {
        _inflightGuestCart = null;
        _inflightGuestCartId = null;
      }
    });
    return future;
  }

  @override
  Future<HomeContentDomain> getHomeContent() async {
    final feed = await _client.home.feed();
    return HomeContentDomain(
      novedades: feed.novedades.map(_toProduct).toList(growable: false),
      masVendidos: feed.masVendidos.map(_toProduct).toList(growable: false),
      favoritos: feed.favoritos.map(_toProduct).toList(growable: false),
      cuackticias: feed.cuackticias.map(_toNewsArticle).toList(growable: false),
    );
  }

  @override
  Future<SearchContentDomain> search({
    required String query,
    String? categoryId,
    int page = 0,
    int pageSize = 50,
  }) async {
    final pageResponse = await _client.search.search(
      query: query,
      categoryId: categoryId,
      page: page,
      pageSize: pageSize,
    );
    return SearchContentDomain(
      filters: MockData.searchFilters,
      results: pageResponse.items.map(_toProduct).toList(growable: false),
      totalCount: pageResponse.totalCount,
    );
  }

  @override
  Future<PdpContentDomain?> getProductDetail(String productId) async {
    final id = int.tryParse(productId);
    if (id == null || id <= 0) return null;
    final detail = await _client.catalog.getProduct(id);
    return detail == null ? null : _toPdp(detail);
  }

  @override
  Future<Set<String>> getFavoriteIds() async {
    if (!isAuthenticated) return const {};
    final ids = await _client.favorites.getIds();
    return ids.map((id) => id.toString()).toSet();
  }

  @override
  Future<void> addFavorite(String productId) async {
    final id = int.tryParse(productId);
    if (id == null) return;
    await _client.favorites.setFavorite(id, true);
  }

  @override
  Future<void> removeFavorite(String productId) async {
    final id = int.tryParse(productId);
    if (id == null) return;
    await _client.favorites.setFavorite(id, false);
  }

  @override
  Future<List<Product>> getFavoriteProducts() async {
    if (!isAuthenticated) return const [];
    final ids = await _client.favorites.getIds();
    final products = <Product>[];
    for (final id in ids) {
      final detail = await _client.catalog.getProduct(id);
      if (detail != null) products.add(_toProduct(detail.product));
    }
    return List.unmodifiable(products);
  }

  @override
  Future<ProfileContentDomain> getProfile() async {
    if (!isAuthenticated) {
      final cartItems = await getCartItemCount();
      return ProfileContentDomain(
        user: const UserProfile(
          name: 'Invitado',
          email: '',
          level: 'G0',
          levelLabel: 'Patito Recién Nacido',
          ducksInHome: 0,
          cuacksClub: 0,
          ordersMade: 0,
          isAuthenticated: false,
        ),
        loyalty: const LoyaltyCardDomain(
          cuacksAvailable: 0,
          cuacksTarget: 600,
          rewardName: 'Pato Neon Astronauta',
        ),
        orders: const <OrderDomain>[],
        cartItems: cartItems,
        wishlistCount: 0,
      );
    }

    final profile = await _client.profile.get();
    final orders = await _client.order.list(page: 0, pageSize: 5);
    return ProfileContentDomain(
      user: _toUserProfile(profile.user),
      loyalty: LoyaltyCardDomain(
        cuacksAvailable: profile.loyalty.cuacksAvailable,
        cuacksTarget: profile.loyalty.cuacksTarget,
        rewardName: profile.loyalty.rewardName,
      ),
      orders: orders.items.map(_toOrderDomain).toList(growable: false),
      cartItems: profile.cartItemCount,
      wishlistCount: profile.favoriteCount,
    );
  }

  @override
  Future<int> getCartItemCount() async {
    final cart = await _getGuestCart();
    return cart.itemCount;
  }

  @override
  Future<void> addToCart(String productId, int quantity) async {
    final id = int.tryParse(productId);
    if (id == null || id <= 0) return;
    await _getGuestCart();
    await _client.cart.addItem(
      productId: id,
      quantity: quantity,
      anonymousId: _guestCartId.id,
    );
  }

  @override
  Future<CartDomain> getCartView() async {
    final cart = await _getGuestCart();
    return _toCartDomain(cart);
  }

  @override
  Future<void> updateCartItemQuantity(int cartItemId, int quantity) async {
    await _getGuestCart();
    await _client.cart.updateQuantity(
      cartItemId: cartItemId,
      quantity: quantity,
      anonymousId: _guestCartId.id,
    );
  }

  @override
  Future<void> removeCartItem(int cartItemId) async {
    await _getGuestCart();
    await _client.cart.removeItem(cartItemId, anonymousId: _guestCartId.id);
  }

  @override
  Future<void> clearCart() async {
    await _getGuestCart();
    await _client.cart.clear(anonymousId: _guestCartId.id);
  }

  @override
  Future<List<OrderListItemDomain>> getOrderList({
    String? status,
    int page = 0,
    int pageSize = 20,
  }) async {
    if (!isAuthenticated) throw const SessionRequiredException();
    final pageResponse = await _client.order.list(
      status: _statusFromName(status),
      page: page,
      pageSize: pageSize,
    );
    return pageResponse.items.map(_toOrderListItem).toList(growable: false);
  }

  @override
  Future<OrderDetailDomain?> getOrderDetail(int orderId) async {
    if (!isAuthenticated) throw const SessionRequiredException();
    final detail = await _client.order.get(orderId);
    return detail == null ? null : _toOrderDetail(detail);
  }

  @override
  Future<OrderDetailDomain> placeOrder({
    required String receiverName,
    required String address,
    required String postalCode,
    required String city,
    required String phone,
    required String paymentMethod,
    bool billingSameAsShipping = true,
    String? billingName,
    String? billingTaxId,
    String? billingPostalCode,
    String? billingAddress,
    String? idempotencyKey,
  }) async {
    if (!isAuthenticated) throw const SessionRequiredException();
    final detail = await _client.order.create(
      receiverName: receiverName,
      shippingAddress: address,
      shippingPostalCode: postalCode,
      shippingCity: city,
      shippingPhone: phone,
      paymentMethod: paymentMethod,
      billingSameAsShipping: billingSameAsShipping,
      billingName: billingName,
      billingTaxId: billingTaxId,
      billingPostalCode: billingPostalCode,
      billingAddress: billingAddress,
      idempotencyKey: idempotencyKey,
    );
    return _toOrderDetail(detail);
  }

  @override
  Future<String> requestPasswordReset(String email) async {
    return await _client.cuackAuth.initiatePasswordReset(email: email);
  }

  @override
  Future<String> verifyResetCode({
    required String resetTokenId,
    required String code,
  }) async {
    return await _client.cuackAuth.verifyResetCode(
      resetTokenId: resetTokenId,
      code: code,
    );
  }

  @override
  Future<void> resetPassword({
    required String token,
    required String newPassword,
  }) async {
    await _client.cuackAuth.resetPassword(
      token: token,
      newPassword: newPassword,
    );
  }

  @override
  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    try {
      await _client.cuackAuth.changePassword(
        currentPassword: currentPassword,
        newPassword: newPassword,
      );
    } on EmailAccountLoginException catch (_) {
      throw const PasswordChangeException(
        PasswordChangeError.invalidCurrentPassword,
      );
    } on EmailAccountRequestException catch (_) {
      throw const PasswordChangeException(PasswordChangeError.policy);
    } catch (_) {
      throw const PasswordChangeException(PasswordChangeError.unknown);
    }
  }

  // -- Mapeos DTO <-> dominio --

  Product _toProduct(cuackdra.Product p) => Product(
    id: p.id?.toString() ?? '',
    name: p.name,
    descriptionShort: p.descriptionShort,
    descriptionFull: p.descriptionFull,
    series: p.series,
    price: p.priceCents / 100,
    originalPrice: p.originalPriceCents == null
        ? null
        : p.originalPriceCents! / 100,
    rating: p.ratingScore,
    reviewCount: p.reviewCount,
    cuackPoints: p.cuackPoints,
    imageUrl: resolveServerAsset(p.imageUrl, _client.host),
    gallery: List.unmodifiable(
      p.gallery.map((g) => resolveServerAsset(g, _client.host)),
    ),
    badges: List.unmodifiable(p.badges),
    categoryId: p.category?.slug ?? 'todos',
    tintColorHex: p.tintColorHex,
    serialNumber: p.serialNumber,
    totalEdition: p.totalEdition,
    // El servidor devuelve una ruta (/models/...). Resolverla aquí y no en el
    // widget mantiene la decisión de "de dónde viene" en una sola parte, igual
    // que las imágenes, y deja a la caché del visor con una clave estable.
    model: p.modelUrl == null
        ? null
        : UrlModelSource(resolveServerAsset(p.modelUrl!, _client.host)),
    modelAutoRotate: p.modelAutoRotate,
  );

  NewsArticle _toNewsArticle(cuackdra.NewsArticle a) => NewsArticle(
    id: a.id?.toString() ?? '',
    title: a.title,
    excerpt: a.excerpt,
    category: a.category,
    imageUrl: resolveServerAsset(a.imageUrl, _client.host),
    date: _formatDate(a.date),
  );

  PdpContentDomain _toPdp(cuackdra.ProductDetail d) => PdpContentDomain(
    product: _toProduct(d.product),
    features: d.features
        .map((f) => ProductFeature(label: f.label, icon: f.icon))
        .toList(growable: false),
    specs: d.specs
        .map((s) => ProductSpec(label: s.label, value: s.value))
        .toList(growable: false),
    careTips: List.unmodifiable(d.careTips),
    reviews: d.reviews
        .map(
          (r) => Review(author: r.author, rating: r.rating, comment: r.comment),
        )
        .toList(growable: false),
  );

  UserProfile _toUserProfile(cuackdra.ProfileUser u) => UserProfile(
    name: u.name,
    email: u.email,
    level: u.level,
    levelLabel: u.levelLabel,
    ducksInHome: u.ducksInHome,
    cuacksClub: u.cuacksClub,
    ordersMade: u.ordersMade,
    isAuthenticated: true,
    avatarUrl: u.avatarUrl,
  );

  OrderDomain _toOrderDomain(cuackdra.OrderView o) {
    final status = o.status;
    return OrderDomain(
      id: o.label,
      title: o.label,
      status: _statusLabel(status),
      inTransit: status == cuackdra.OrderStatus.in_transit,
      eta: _etaLabel(status),
    );
  }

  OrderListItemDomain _toOrderListItem(cuackdra.OrderView o) {
    return OrderListItemDomain(
      id: o.id,
      label: o.label,
      status: o.status.name,
      totalCents: o.totalCents,
      createdAt: o.createdAt,
      eta: o.eta,
      itemCount: o.itemCount,
      cuacksEarned: o.cuacksEarned,
      receiverName: o.receiverName,
      shippingCity: o.shippingCity,
      paymentMethod: o.paymentMethod,
    );
  }

  OrderDetailDomain _toOrderDetail(cuackdra.OrderDetail d) {
    return OrderDetailDomain(
      order: _toOrderListItem(d.order),
      items: d.items
          .map(
            (i) => OrderItemDomain(
              productId: i.productId,
              product: i.product == null ? null : _toProduct(i.product!),
              quantity: i.quantity,
              unitPriceCents: i.unitPriceCents,
              cuackPointsEarned: i.cuackPointsEarned,
            ),
          )
          .toList(growable: false),
      cuacksEarned: d.cuacksEarned,
      shippingInfo: d.receiverName == null
          ? null
          : ShippingInfoDomain(
              receiverName: d.receiverName!,
              address: d.shippingAddress ?? '',
              postalCode: d.shippingPostalCode ?? '',
              city: d.shippingCity ?? '',
              phone: d.shippingPhone ?? '',
              paymentMethod: d.paymentMethod ?? 'card',
              billingSameAsShipping: d.billingSameAsShipping,
              billingName: d.billingName,
              billingTaxId: d.billingTaxId,
              billingPostalCode: d.billingPostalCode,
              billingAddress: d.billingAddress,
            ),
    );
  }

  CartDomain _toCartDomain(cuackdra.CartView cart) {
    final items = <CartItemDomain>[];
    for (final item in cart.items) {
      final product = item.product;
      if (product == null) continue;
      items.add(
        CartItemDomain(
          cartItemId: item.cartItemId,
          product: _toProduct(product),
          quantity: item.quantity,
          lineTotalCents: item.lineTotalCents,
        ),
      );
    }
    return CartDomain(
      items: List.unmodifiable(items),
      totalCents: cart.totalCents,
      itemCount: cart.itemCount,
    );
  }

  cuackdra.OrderStatus? _statusFromName(String? name) {
    if (name == null) return null;
    for (final status in cuackdra.OrderStatus.values) {
      if (status.name == name) return status;
    }
    return null;
  }

  String _statusLabel(cuackdra.OrderStatus status) {
    switch (status) {
      case cuackdra.OrderStatus.preparing:
        return 'Preparando';
      case cuackdra.OrderStatus.in_transit:
        return 'En Camino';
      case cuackdra.OrderStatus.delivered:
        return 'Entregado';
      case cuackdra.OrderStatus.cancelled:
        return 'Cancelado';
    }
  }

  String _etaLabel(cuackdra.OrderStatus status) {
    switch (status) {
      case cuackdra.OrderStatus.preparing:
        return 'En preparación';
      case cuackdra.OrderStatus.in_transit:
        return 'Llega mañana';
      case cuackdra.OrderStatus.delivered:
        return 'Entregado';
      case cuackdra.OrderStatus.cancelled:
        return 'Cancelado';
    }
  }

  static const List<String> _months = [
    'Ene',
    'Feb',
    'Mar',
    'Abr',
    'May',
    'Jun',
    'Jul',
    'Ago',
    'Sep',
    'Oct',
    'Nov',
    'Dic',
  ];

  String _formatDate(DateTime date) {
    final local = date.toLocal();
    return '${local.day.toString().padLeft(2, '0')} '
        '${_months[local.month - 1]} ${local.year}';
  }
}

/// Traduce un `StoreUpdate` del protocolo Serverpod al evento de dominio.
/// Top-level para poder testearlo sin red ni client.
StoreEvent storeUpdateToEvent(cuackdra.StoreUpdate update) {
  final kind = switch (update.kind) {
    cuackdra.StoreUpdateKind.catalogChanged => StoreEventKind.catalogChanged,
    cuackdra.StoreUpdateKind.favoriteChanged => StoreEventKind.favoriteChanged,
    cuackdra.StoreUpdateKind.orderCreated => StoreEventKind.orderCreated,
    cuackdra.StoreUpdateKind.orderStatusChanged =>
      StoreEventKind.orderStatusChanged,
    cuackdra.StoreUpdateKind.homeContentChanged =>
      StoreEventKind.homeContentChanged,
  };
  return StoreEvent(
    kind: kind,
    productId: update.productId,
    orderId: update.orderId,
    favoriteProductId: update.favoriteProductId,
    favoriteAdded: update.favoriteAdded,
  );
}
