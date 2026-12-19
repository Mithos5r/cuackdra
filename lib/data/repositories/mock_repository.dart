import 'dart:async';

import '../../domain/cart_domain.dart';
import '../../domain/home_domain.dart';
import '../../domain/order_domain.dart';
import '../../domain/password_change_exception.dart';
import '../../domain/pdp_domain.dart';
import '../../domain/product.dart';
import '../../domain/profile_domain.dart';
import '../../domain/search_domain.dart';
import '../../domain/session_required_exception.dart';
import '../../domain/store_event.dart';
import '../mock_data.dart';
import 'app_repository.dart';

/// Pedido mock: resumen + líneas coherentes con el catálogo.
final class _MockOrder {
  final OrderListItemDomain summary;
  final List<OrderItemDomain> items;

  const _MockOrder({required this.summary, required this.items});
}

List<_MockOrder> _buildMockOrders() {
  Product productById(String id) => MockData.productById(id)!;

  _MockOrder build({
    required int id,
    required String status,
    required DateTime createdAt,
    DateTime? eta,
    required List<(String productId, int quantity)> rows,
  }) {
    final orderItems = <OrderItemDomain>[];
    var totalCents = 0;
    var cuacks = 0;
    var count = 0;
    for (final (productId, quantity) in rows) {
      final product = productById(productId);
      final unitPriceCents = (product.price * 100).round();
      totalCents += unitPriceCents * quantity;
      cuacks += product.cuackPoints * quantity;
      count += quantity;
      orderItems.add(
        OrderItemDomain(
          productId: product.id == '' ? 0 : int.parse(product.id),
          product: product,
          quantity: quantity,
          unitPriceCents: unitPriceCents,
          cuackPointsEarned: product.cuackPoints * quantity,
        ),
      );
    }
    return _MockOrder(
      summary: OrderListItemDomain(
        id: id,
        label: 'CQ-$id',
        status: status,
        totalCents: totalCents,
        createdAt: createdAt,
        eta: eta,
        itemCount: count,
        cuacksEarned: cuacks,
      ),
      items: orderItems,
    );
  }

  final now = DateTime.now();
  return [
    build(
      id: 8821,
      status: 'in_transit',
      createdAt: now.subtract(const Duration(hours: 2)),
      eta: now.add(const Duration(hours: 4)),
      rows: const [('10', 1), ('9', 1)],
    ),
    build(
      id: 8904,
      status: 'preparing',
      createdAt: now.subtract(const Duration(hours: 5)),
      eta: now.add(const Duration(days: 1)),
      rows: const [('2', 1)],
    ),
    build(
      id: 8540,
      status: 'delivered',
      createdAt: now.subtract(const Duration(days: 3)),
      eta: now.subtract(const Duration(days: 2)),
      rows: const [('5', 1), ('7', 2)],
    ),
    build(
      id: 8201,
      status: 'cancelled',
      createdAt: now.subtract(const Duration(days: 5)),
      rows: const [('3', 1)],
    ),
  ];
}

/// Implementación mock (Fase 4): replica el prototipo síncrono sobre
/// [MockData] con estado en memoria para sesión, favoritos y carrito.
class MockAppRepository implements AppRepository {
  MockAppRepository() {
    _authController.add(_authenticated);
  }

  bool _authenticated = false;
  String? _currentEmail;
  final StreamController<bool> _authController =
      StreamController<bool>.broadcast();

  final Set<String> _favorites = <String>{};

  /// Líneas del carrito: `cartItemId` -> (producto, cantidad).
  final Map<int, (Product, int)> _cartItems = <int, (Product, int)>{};
  int _nextCartItemId = 1;

  late final List<_MockOrder> _orders = _buildMockOrders();
  final Map<String, OrderDetailDomain> _ordersByIdempotencyKey = {};
  int _nextOrderId = 9923;

  static const String _mockCode = '12345678';
  final Map<String, String> _accounts = <String, String>{
    'socio@cuackdra.test': 'cuackdra123',
  };
  String? _pendingRegisterToken;
  String? _pendingResetToken;
  bool _resetCodeValid = false;

  @override
  bool get isAuthenticated => _authenticated;

  @override
  Stream<bool> get authStateChanges => _authController.stream;

  @override
  Stream<StoreEvent> get storeEvents => const Stream.empty();

  void _seedDemoState() {
    if (_favorites.isEmpty) _favorites.addAll(const {'5', '7'});
    if (_cartItems.isEmpty) {
      _cartItems[_nextCartItemId++] = (MockData.productById('9')!, 1);
      _cartItems[_nextCartItemId++] = (MockData.productById('10')!, 1);
    }
  }

  @override
  Future<void> signInAsGuest() async {
    _authenticated = true;
    // Guest entra con la cuenta demo sembrada: así el flujo de cambio de
    // contraseña (que exige una sesión de email) funciona en modo mock.
    _currentEmail = 'socio@cuackdra.test';
    _authController.add(true);
    _seedDemoState();
  }

  @override
  Future<void> signInWithGoogle() async {
    _authenticated = true;
    _currentEmail = null;
    _authController.add(true);
    _seedDemoState();
  }

  @override
  Future<bool> login(String email, String password) async {
    final normalized = email.trim().toLowerCase();
    final current = _accounts[normalized];
    if (current == null || current != password) return false;

    _authenticated = true;
    _currentEmail = normalized;
    _authController.add(true);
    _seedDemoState();
    return true;
  }

  @override
  Future<String> register({
    required String email,
    required String password,
    required String name,
  }) async {
    final normalized = email.trim().toLowerCase();
    if (_accounts.containsKey(normalized)) {
      throw StateError('La cuenta ya está registrada');
    }
    _accounts[normalized] = password;
    _pendingRegisterToken = 'reg-$normalized';
    return _pendingRegisterToken!;
  }

  @override
  Future<bool> finishRegistration({
    required String registerToken,
    required String code,
  }) async {
    if (_pendingRegisterToken != registerToken || code != _mockCode) {
      throw StateError('Código de verificación inválido');
    }
    _pendingRegisterToken = null;
    _authenticated = true;
    _authController.add(true);
    _seedDemoState();
    return true;
  }

  @override
  Future<void> resendRegistrationCode({required String registerToken}) async {
    if (_pendingRegisterToken != registerToken) {
      throw StateError('Solicitud de registro inválida');
    }
    // El código mock es fijo; basta con validar que el token siga pendiente.
  }

  @override
  Future<void> signOut() async {
    _authenticated = false;
    _currentEmail = null;
    _authController.add(false);
    _favorites.clear();
    _cartItems.clear();
  }

  @override
  Future<HomeContentDomain> getHomeContent() async => MockData.home;

  @override
  Future<SearchContentDomain> search({
    required String query,
    String? categoryId,
    int page = 0,
    int pageSize = 50,
  }) async {
    final normalizedQuery = query.trim().toLowerCase();
    var results = MockData.fullCatalog.where((p) {
      final matchesQuery =
          normalizedQuery.isEmpty ||
          p.name.toLowerCase().contains(normalizedQuery) ||
          p.descriptionShort.toLowerCase().contains(normalizedQuery) ||
          p.series.toLowerCase().contains(normalizedQuery);
      final matchesFilter =
          categoryId == null ||
          categoryId == 'todos' ||
          p.categoryId == categoryId;
      return matchesQuery && matchesFilter;
    }).toList();

    final start = page * pageSize;
    final total = results.length;
    results = results.skip(start).take(pageSize).toList(growable: false);
    return SearchContentDomain(
      filters: MockData.searchFilters,
      results: results,
      totalCount: total,
    );
  }

  @override
  Future<PdpContentDomain?> getProductDetail(String productId) async {
    final product = MockData.productById(productId);
    return product == null ? null : MockData.pdpFor(product);
  }

  @override
  Future<Set<String>> getFavoriteIds() async => Set.unmodifiable(_favorites);

  @override
  Future<void> addFavorite(String productId) async {
    _favorites.add(productId);
  }

  @override
  Future<void> removeFavorite(String productId) async {
    _favorites.remove(productId);
  }

  @override
  Future<List<Product>> getFavoriteProducts() async => List.unmodifiable(
    _favorites.map(MockData.productById).whereType<Product>(),
  );

  @override
  Future<ProfileContentDomain> getProfile() async {
    final authenticated = _authenticated;
    final profile = MockData.profileFor(authenticated: authenticated);
    return ProfileContentDomain(
      user: profile.user,
      loyalty: profile.loyalty,
      orders: profile.orders,
      cartItems: await getCartItemCount(),
      wishlistCount: _favorites.length,
    );
  }

  @override
  Future<int> getCartItemCount() async =>
      _cartItems.values.fold<int>(0, (sum, entry) => sum + entry.$2);

  @override
  Future<void> addToCart(String productId, int quantity) async {
    final product = MockData.productById(productId);
    if (product == null) return;
    int? existingId;
    for (final entry in _cartItems.entries) {
      if (entry.value.$1.id == product.id) {
        existingId = entry.key;
        break;
      }
    }
    if (existingId != null) {
      final (_, currentQuantity) = _cartItems[existingId]!;
      _cartItems[existingId] = (product, currentQuantity + quantity);
    } else {
      _cartItems[_nextCartItemId++] = (product, quantity);
    }
  }

  @override
  Future<CartDomain> getCartView() async {
    int totalCents = 0;
    int itemCount = 0;
    final items = <CartItemDomain>[];
    _cartItems.forEach((cartItemId, entry) {
      final (product, quantity) = entry;
      final lineTotal = (product.price * quantity * 100).round();
      totalCents += lineTotal;
      itemCount += quantity;
      items.add(
        CartItemDomain(
          cartItemId: cartItemId,
          product: product,
          quantity: quantity,
          lineTotalCents: lineTotal,
        ),
      );
    });
    return CartDomain(
      items: items,
      totalCents: totalCents,
      itemCount: itemCount,
    );
  }

  @override
  Future<void> updateCartItemQuantity(int cartItemId, int quantity) async {
    final entry = _cartItems[cartItemId];
    if (entry == null) return;
    if (quantity <= 0) {
      _cartItems.remove(cartItemId);
    } else {
      _cartItems[cartItemId] = (entry.$1, quantity);
    }
  }

  @override
  Future<void> removeCartItem(int cartItemId) async {
    _cartItems.remove(cartItemId);
  }

  @override
  Future<void> clearCart() async {
    _cartItems.clear();
  }

  @override
  Future<List<OrderListItemDomain>> getOrderList({
    String? status,
    int page = 0,
    int pageSize = 20,
  }) async {
    if (!_authenticated) return const [];
    final filtered = status == null
        ? _orders
        : _orders.where((o) => o.summary.status == status).toList();
    final start = page * pageSize;
    return filtered
        .skip(start)
        .take(pageSize)
        .map((o) => o.summary)
        .toList(growable: false);
  }

  @override
  Future<OrderDetailDomain?> getOrderDetail(int orderId) async {
    if (!_authenticated) return null;
    for (final order in _orders) {
      if (order.summary.id == orderId) {
        return OrderDetailDomain(
          order: order.summary,
          items: order.items,
          cuacksEarned: order.summary.cuacksEarned,
          shippingInfo: _shippingInfoOf(order.summary),
        );
      }
    }
    return null;
  }

  ShippingInfoDomain? _shippingInfoOf(OrderListItemDomain summary) =>
      _placedShippingInfo[summary.id];

  final Map<int, ShippingInfoDomain> _placedShippingInfo =
      <int, ShippingInfoDomain>{};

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
    if (!_authenticated) throw const SessionRequiredException();
    final key = idempotencyKey?.trim();
    if (key != null && key.isNotEmpty) {
      final existing = _ordersByIdempotencyKey[key];
      if (existing != null) return existing;
    }

    final cart = await getCartView();
    if (cart.items.isEmpty) throw StateError('Carrito vacío');

    final orderItems = <OrderItemDomain>[];
    var totalCents = 0;
    var cuacks = 0;
    var count = 0;
    for (final item in cart.items) {
      final product = item.product;
      totalCents += item.lineTotalCents;
      cuacks += product.cuackPoints * item.quantity;
      count += item.quantity;
      orderItems.add(
        OrderItemDomain(
          productId: int.parse(product.id),
          product: product,
          quantity: item.quantity,
          unitPriceCents: (product.price * 100).round(),
          cuackPointsEarned: product.cuackPoints * item.quantity,
        ),
      );
    }

    final id = _nextOrderId++;
    final now = DateTime.now();
    final summary = OrderListItemDomain(
      id: id,
      label: 'CQ-$id',
      status: 'preparing',
      totalCents: totalCents,
      createdAt: now,
      eta: now.add(const Duration(days: 1)),
      itemCount: count,
      cuacksEarned: cuacks,
      receiverName: receiverName,
      shippingCity: city,
      paymentMethod: paymentMethod,
    );
    final shippingInfo = ShippingInfoDomain(
      receiverName: receiverName,
      address: address,
      postalCode: postalCode,
      city: city,
      phone: phone,
      paymentMethod: paymentMethod,
      billingSameAsShipping: billingSameAsShipping,
      billingName: billingName,
      billingTaxId: billingTaxId,
      billingPostalCode: billingPostalCode,
      billingAddress: billingAddress,
    );
    _placedShippingInfo[id] = shippingInfo;
    _orders.insert(0, _MockOrder(summary: summary, items: orderItems));
    _cartItems.clear();

    final detail = OrderDetailDomain(
      order: summary,
      items: orderItems,
      cuacksEarned: cuacks,
      shippingInfo: shippingInfo,
    );
    if (key != null && key.isNotEmpty) {
      _ordersByIdempotencyKey[key] = detail;
    }
    return detail;
  }

  @override
  Future<String> requestPasswordReset(String email) async {
    final normalized = email.trim().toLowerCase();
    if (!_accounts.containsKey(normalized)) {
      throw StateError('No hay cuenta registrada para este correo');
    }
    _pendingResetToken = 'reset-$normalized';
    _resetCodeValid = true;
    return _pendingResetToken!;
  }

  @override
  Future<String> verifyResetCode({
    required String resetTokenId,
    required String code,
  }) async {
    if (_pendingResetToken != resetTokenId || code != _mockCode) {
      throw StateError('Código de verificación inválido');
    }
    _resetCodeValid = true;
    return 'finish-$_pendingResetToken';
  }

  @override
  Future<void> resetPassword({
    required String token,
    required String newPassword,
  }) async {
    if (!_resetCodeValid || token != 'finish-$_pendingResetToken') {
      throw StateError('Token de reset inválido');
    }
    _resetCodeValid = false;
    _pendingResetToken = null;
    _authenticated = false;
    _currentEmail = null;
    _authController.add(false);
  }

  @override
  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    final email = _currentEmail;
    if (email == null || !_accounts.containsKey(email)) {
      throw const PasswordChangeException(PasswordChangeError.unknown);
    }
    if (_accounts[email] != currentPassword) {
      throw const PasswordChangeException(
        PasswordChangeError.invalidCurrentPassword,
      );
    }
    _accounts[email] = newPassword;
  }
}
