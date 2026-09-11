import 'dart:async';

import 'package:cuackdra_client/cuackdra_client.dart' as cuackdra;
import 'package:google_sign_in/google_sign_in.dart';
import 'package:serverpod_auth_core_flutter/serverpod_auth_core_flutter.dart'
    hide UserProfile;
import 'package:serverpod_flutter/serverpod_flutter.dart';

import '../../../domain/home_domain.dart';
import '../../../domain/pdp_domain.dart';
import '../../../domain/product.dart';
import '../../../domain/profile_domain.dart';
import '../../../domain/search_domain.dart';
import '../../mock_data.dart';
import '../app_repository.dart';

/// Implementación real (Fase 4): consume el backend Serverpod vía
/// `cuackdra_client`. Se construye con [RemoteAppRepository.initialize] desde
/// `main()` (modo `--dart-define=MOCK=false`).
class RemoteAppRepository implements AppRepository {
  RemoteAppRepository._(this._client, this._authSessionManager);

  final cuackdra.Client _client;
  final FlutterAuthSessionManager _authSessionManager;

  final StreamController<bool> _authController =
      StreamController<bool>.broadcast();

  /// Construye el client junto con el gestor de sesión Flutter, lo conecta al
  /// servidor configurado y restaura la sesión persistida.
  static Future<RemoteAppRepository> initialize() async {
    final serverUrl = await getServerUrl();
    final authSessionManager = FlutterAuthSessionManager();
    final client = cuackdra.Client(serverUrl);
    client.authSessionManager = authSessionManager;
    final connectivityMonitor = FlutterConnectivityMonitor();
    client.connectivityMonitor = connectivityMonitor;

    final repository = RemoteAppRepository._(client, authSessionManager);
    authSessionManager.authInfoListenable.addListener(() {
      repository._authController.add(authSessionManager.isAuthenticated);
    });

    // Restaura y valida la sesión persistida (best-effort: sin red devuelve
    // false sin expulsar al usuario).
    await authSessionManager.initialize();
    return repository;
  }

  cuackdra.Client get client => _client;

  @override
  bool get isAuthenticated => _authSessionManager.isAuthenticated;

  @override
  Stream<bool> get authStateChanges => _authController.stream;

  @override
  Future<void> signInAsGuest() async {
    throw UnsupportedError(
      'Modo real: inicia sesión con cuentas del servidor.',
    );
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
  }

  @override
  Future<void> signOut() async {
    await _client.auth.signOutDevice();
  }

  @override
  Future<bool> login(String email, String password) async {
    await _client.cuackAuth.login(email: email, password: password);
    final isNowAuthenticated = _authSessionManager.isAuthenticated;
    if (isNowAuthenticated) {
      _authController.add(true);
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
    return isAuthenticated;
  }

  @override
  Future<HomeContentDomain> getHomeContent() async {
    final feed = await _client.home.feed();
    return HomeContentDomain(
      novedades: feed.novedades.map(_toProduct).toList(growable: false),
      masVendidos: feed.masVendidos.map(_toProduct).toList(growable: false),
      cuackticias: feed.cuackticias
          .map(_toNewsArticle)
          .toList(growable: false),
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
    );
  }

  @override
  Future<PdpContentDomain?> getProductDetail(String productId) async {
    final detail = await _client.catalog.getProduct(int.parse(productId));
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
    await _client.favorites.toggle(int.parse(productId));
  }

  @override
  Future<void> removeFavorite(String productId) async {
    await _client.favorites.toggle(int.parse(productId));
  }

  @override
  Future<ProfileContentDomain> getProfile() async {
    if (!isAuthenticated) {
      return const ProfileContentDomain(
        user: UserProfile(
          name: 'Invitado',
          email: '',
          level: 'G0',
          levelLabel: 'Patito Recién Nacido',
          ducksInHome: 0,
          cuacksClub: 0,
          ordersMade: 0,
          isAuthenticated: false,
        ),
        loyalty: LoyaltyCardDomain(
          cuacksAvailable: 0,
          cuacksTarget: 600,
          rewardName: 'Pato Neon Astronauta',
        ),
        orders: <OrderDomain>[],
        cartItems: 0,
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
    if (!isAuthenticated) return 0;
    final cart = await _client.cart.getCart();
    return cart.itemCount;
  }

  @override
  Future<void> addToCart(String productId, int quantity) async {
    await _client.cart.addItem(
      productId: int.parse(productId),
      quantity: quantity,
    );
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
    imageUrl: p.imageUrl,
    gallery: List.unmodifiable(p.gallery),
    badges: List.unmodifiable(p.badges),
    categoryId: p.category?.slug ?? 'todos',
    tintColorHex: p.tintColorHex,
    serialNumber: p.serialNumber,
    totalEdition: p.totalEdition,
  );

  NewsArticle _toNewsArticle(cuackdra.NewsArticle a) => NewsArticle(
    id: a.id?.toString() ?? '',
    title: a.title,
    excerpt: a.excerpt,
    category: a.category,
    imageUrl: a.imageUrl,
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
        .map((r) => Review(author: r.author, rating: r.rating, comment: r.comment))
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
      id: 'ORD-${o.id.toString().padLeft(4, '0')}',
      title: o.label,
      status: _statusLabel(status),
      inTransit: status == cuackdra.OrderStatus.in_transit,
      eta: _etaLabel(status),
    );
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