import 'package:serverpod/serverpod.dart' hide Order;

import '../generated/protocol.dart';
import '../shared/rate_limit.dart';
import '../shared/server_user_utils.dart';
import '../shared/store_channels.dart';

/// User-scoped order management.
class OrderEndpoint extends Endpoint {
  /// Converts the user's current cart into an order: snapshots the prices and
  /// Cuack points, empties the cart, increments `ordersMade` and credits
  /// `cuacksClub`. Throws [CuackServerException] with code `emptyCart` when the
  /// cart has no items.
  ///
  /// The shipping address, billing details and payment method come from the
  /// checkout flow and are stored on the order row for display in the order
  /// detail / confirmation screens.
  Future<OrderDetail> create(
    Session session, {
    required String receiverName,
    required String shippingAddress,
    required String shippingPostalCode,
    required String shippingCity,
    required String shippingPhone,
    required String paymentMethod,
    bool billingSameAsShipping = true,
    String? billingName,
    String? billingTaxId,
    String? billingPostalCode,
    String? billingAddress,
    String? idempotencyKey,
  }) async {
    final input = _validateOrderInput(
      receiverName: receiverName,
      shippingAddress: shippingAddress,
      shippingPostalCode: shippingPostalCode,
      shippingCity: shippingCity,
      shippingPhone: shippingPhone,
      paymentMethod: paymentMethod,
      billingSameAsShipping: billingSameAsShipping,
      billingName: billingName,
      billingTaxId: billingTaxId,
      billingPostalCode: billingPostalCode,
      billingAddress: billingAddress,
      idempotencyKey: idempotencyKey,
    );

    final user = await getServerUser(session);
    await enforceRateLimit(
      session,
      source: 'order_create',
      key: 'user-${user.id}',
      maxAttempts: 20,
      window: const Duration(hours: 1),
    );
    if (input.idempotencyKey != null) {
      final existing = await _findByIdempotencyKey(
        session,
        user.id!,
        input.idempotencyKey!,
      );
      if (existing != null) return _detail(session, existing);
    }

    final cart = await ensureCartFor(session, user);

    final rows = await CartItem.db.find(
      session,
      where: (t) => t.cartId.equals(cart.id),
      include: CartItem.include(product: Product.include()),
    );
    if (rows.isEmpty) {
      throw CuackServerException(code: 'emptyCart');
    }

    try {
      final result = await _createOrderTransaction(
        session,
        user,
        cart,
        rows,
        input,
      );

      await session.messages.postMessage(
        StoreChannels.staff,
        StoreUpdate(
          kind: StoreUpdateKind.orderCreated,
          orderId: result.order.id,
        ),
      );
      await session.messages.postMessage(
        StoreChannels.user(result.order.serverUserId),
        StoreUpdate(
          kind: StoreUpdateKind.orderCreated,
          orderId: result.order.id,
        ),
      );

      return OrderDetail(
        order: await _view(
          session,
          result.order,
          itemCount: result.itemCount,
          cuacksEarned: result.cuacksEarned,
        ),
        items: result.items,
        cuacksEarned: result.cuacksEarned,
        receiverName: result.order.receiverName,
        shippingAddress: result.order.shippingAddress,
        shippingPostalCode: result.order.shippingPostalCode,
        shippingCity: result.order.shippingCity,
        shippingPhone: result.order.shippingPhone,
        paymentMethod: result.order.paymentMethod,
        billingSameAsShipping: result.order.billingSameAsShipping,
        billingName: result.order.billingName,
        billingTaxId: result.order.billingTaxId,
        billingPostalCode: result.order.billingPostalCode,
        billingAddress: result.order.billingAddress,
      );
    } catch (error) {
      // Si otra petición con la misma clave ganó la carrera de la
      // transacción, la restricción única falla: devolvemos ese pedido en
      // lugar de duplicarlo o propagar un 500.
      if (input.idempotencyKey != null) {
        final existing = await _findByIdempotencyKey(
          session,
          user.id!,
          input.idempotencyKey!,
        );
        if (existing != null) return _detail(session, existing);
      }
      rethrow;
    }
  }

  Future<OrderDetail> _detail(Session session, Order order) async {
    final items = await OrderItem.db.find(
      session,
      where: (t) => t.orderId.equals(order.id),
      include: OrderItem.include(product: Product.include()),
    );
    final cuacksEarned = items.fold<int>(
      0,
      (sum, item) => sum + item.cuackPointsEarned,
    );
    final itemCount = items.fold<int>(0, (sum, item) => sum + item.quantity);
    return OrderDetail(
      order: await _view(
        session,
        order,
        itemCount: itemCount,
        cuacksEarned: cuacksEarned,
      ),
      items: items,
      cuacksEarned: cuacksEarned,
      receiverName: order.receiverName,
      shippingAddress: order.shippingAddress,
      shippingPostalCode: order.shippingPostalCode,
      shippingCity: order.shippingCity,
      shippingPhone: order.shippingPhone,
      paymentMethod: order.paymentMethod,
      billingSameAsShipping: order.billingSameAsShipping,
      billingName: order.billingName,
      billingTaxId: order.billingTaxId,
      billingPostalCode: order.billingPostalCode,
      billingAddress: order.billingAddress,
    );
  }

  Future<Order?> _findByIdempotencyKey(
    Session session,
    int userId,
    String key,
  ) {
    return Order.db.findFirstRow(
      session,
      where: (t) =>
          t.serverUserId.equals(userId) & t.idempotencyKey.equals(key),
    );
  }

  Future<
    ({
      Order order,
      List<OrderItem> items,
      int cuacksEarned,
      int itemCount,
    })
  >
  _createOrderTransaction(
    Session session,
    ServerUser user,
    Cart cart,
    List<CartItem> rows,
    _OrderInput input,
  ) {
    return session.db.transaction((transaction) async {
      var totalCents = 0;
      var cuacksEarned = 0;
      var itemCount = 0;
      for (final row in rows) {
        final product = row.product;
        if (product == null) continue;
        totalCents += product.priceCents * row.quantity;
        cuacksEarned += product.cuackPoints * row.quantity;
        itemCount += row.quantity;
      }

      final order = await Order.db.insertRow(
        session,
        Order(
          serverUserId: user.id!,
          status: OrderStatus.preparing,
          totalCents: totalCents,
          eta: DateTime.now().add(const Duration(minutes: 45)),
          createdAt: DateTime.now(),
          receiverName: input.receiverName,
          shippingAddress: input.shippingAddress,
          shippingPostalCode: input.shippingPostalCode,
          shippingCity: input.shippingCity,
          shippingPhone: input.shippingPhone,
          paymentMethod: input.paymentMethod,
          billingSameAsShipping: input.billingSameAsShipping,
          billingName: input.billingName,
          billingTaxId: input.billingTaxId,
          billingPostalCode: input.billingPostalCode,
          billingAddress: input.billingAddress,
          idempotencyKey: input.idempotencyKey,
        ),
        transaction: transaction,
      );

      final items = <OrderItem>[];
      for (final row in rows) {
        final product = row.product;
        if (product == null) continue;
        items.add(
          await OrderItem.db.insertRow(
            session,
            OrderItem(
              orderId: order.id!,
              productId: row.productId,
              quantity: row.quantity,
              unitPriceCents: product.priceCents,
              cuackPointsEarned: product.cuackPoints * row.quantity,
            ),
            transaction: transaction,
          ),
        );
      }

      user.ordersMade += 1;
      user.cuacksClub += cuacksEarned;
      await ServerUser.db.updateRow(session, user, transaction: transaction);

      await CartItem.db.deleteWhere(
        session,
        where: (t) => t.cartId.equals(cart.id),
        transaction: transaction,
      );

      return (
        order: order,
        items: items,
        cuacksEarned: cuacksEarned,
        itemCount: itemCount,
      );
    });
  }

  /// Returns the order detail, or `null` if it does not exist or belongs to
  /// another user.
  Future<OrderDetail?> get(Session session, int id) async {
    final user = await getServerUser(session);
    final order = await Order.db.findFirstRow(
      session,
      where: (t) => t.id.equals(id) & t.serverUserId.equals(user.id),
    );
    if (order == null) return null;
    return _detail(session, order);
  }

  /// Paginated, newest-first order history for the current user, optionally
  /// filtered by [status].
  Future<OrderPage> list(
    Session session, {
    OrderStatus? status,
    required int page,
    required int pageSize,
  }) async {
    if (page < 0 || pageSize <= 0 || pageSize > 100) {
      throw CuackServerException(code: 'invalidPagination');
    }

    final user = await getServerUser(session);
    final where = _orderWhere(user.id!, status);

    final orders = await Order.db.find(
      session,
      where: where,
      orderByList: (t) => [t.createdAt.desc()],
      limit: pageSize,
      offset: page * pageSize,
    );
    final items = <OrderView>[];
    for (final order in orders) {
      final orderItems = await OrderItem.db.find(
        session,
        where: (o) => o.orderId.equals(order.id),
      );
      final itemCount = orderItems.fold<int>(0, (sum, o) => sum + o.quantity);
      final cuacksEarned = orderItems.fold<int>(
        0,
        (sum, o) => sum + o.cuackPointsEarned,
      );
      items.add(
        await _view(
          session,
          order,
          itemCount: itemCount,
          cuacksEarned: cuacksEarned,
        ),
      );
    }

    final totalCount = await Order.db.count(session, where: where);
    return OrderPage(
      items: items,
      totalCount: totalCount,
      page: page,
      pageSize: pageSize,
      hasMore: (page + 1) * pageSize < totalCount,
    );
  }

  WhereExpressionBuilder<OrderTable> _orderWhere(
    int userId,
    OrderStatus? status,
  ) {
    return (t) {
      var expr = t.serverUserId.equals(userId);
      if (status != null) {
        expr = expr & t.status.equals(status);
      }
      return expr;
    };
  }

  Future<OrderView> _view(
    Session session,
    Order order, {
    required int itemCount,
    required int cuacksEarned,
  }) async {
    return OrderView(
      id: order.id!,
      status: order.status,
      totalCents: order.totalCents,
      createdAt: order.createdAt,
      eta: order.eta,
      itemCount: itemCount,
      cuacksEarned: cuacksEarned,
      label: 'ORD-${order.id}',
      receiverName: order.receiverName,
      shippingCity: order.shippingCity,
      paymentMethod: order.paymentMethod,
    );
  }

  static final RegExp _postalPattern = RegExp(r'^\d{4,10}$');
  static final RegExp _phonePattern = RegExp(r'^[0-9 +().-]{5,30}$');

  bool _validLength(String value, int min, int max) =>
      value.length >= min && value.length <= max;

  /// Valida y normaliza todos los campos del checkout antes de abrir la
  /// transacción: el cliente no es la única frontera de confianza.
  _OrderInput _validateOrderInput({
    required String receiverName,
    required String shippingAddress,
    required String shippingPostalCode,
    required String shippingCity,
    required String shippingPhone,
    required String paymentMethod,
    required bool billingSameAsShipping,
    String? billingName,
    String? billingTaxId,
    String? billingPostalCode,
    String? billingAddress,
    String? idempotencyKey,
  }) {
    final name = receiverName.trim();
    final address = shippingAddress.trim();
    final postal = shippingPostalCode.trim();
    final city = shippingCity.trim();
    final phone = shippingPhone.trim();
    if (!_validLength(name, 1, 120) ||
        !_validLength(address, 1, 250) ||
        !_postalPattern.hasMatch(postal) ||
        !_validLength(city, 1, 100) ||
        !_phonePattern.hasMatch(phone)) {
      throw CuackServerException(code: 'invalidShipping');
    }

    final method = paymentMethod.trim().toLowerCase();
    if (method != 'transfer' && method != 'card') {
      throw CuackServerException(code: 'invalidPaymentMethod');
    }

    String? bName;
    String? bTaxId;
    String? bPostal;
    String? bAddress;
    if (!billingSameAsShipping) {
      bName = billingName?.trim();
      bTaxId = billingTaxId?.trim();
      bPostal = billingPostalCode?.trim();
      bAddress = billingAddress?.trim();
      if (bName == null ||
          !_validLength(bName, 1, 150) ||
          bTaxId == null ||
          !_validLength(bTaxId, 1, 30) ||
          bPostal == null ||
          !_postalPattern.hasMatch(bPostal) ||
          bAddress == null ||
          !_validLength(bAddress, 1, 250)) {
        throw CuackServerException(code: 'invalidBilling');
      }
    }

    final key = idempotencyKey?.trim();
    if (key != null && !_validLength(key, 1, 120)) {
      throw CuackServerException(code: 'invalidIdempotencyKey');
    }

    return _OrderInput(
      receiverName: name,
      shippingAddress: address,
      shippingPostalCode: postal,
      shippingCity: city,
      shippingPhone: phone,
      paymentMethod: method,
      billingSameAsShipping: billingSameAsShipping,
      billingName: bName,
      billingTaxId: bTaxId,
      billingPostalCode: bPostal,
      billingAddress: bAddress,
      idempotencyKey: key,
    );
  }
}

class _OrderInput {
  final String receiverName;
  final String shippingAddress;
  final String shippingPostalCode;
  final String shippingCity;
  final String shippingPhone;
  final String paymentMethod;
  final bool billingSameAsShipping;
  final String? billingName;
  final String? billingTaxId;
  final String? billingPostalCode;
  final String? billingAddress;
  final String? idempotencyKey;

  const _OrderInput({
    required this.receiverName,
    required this.shippingAddress,
    required this.shippingPostalCode,
    required this.shippingCity,
    required this.shippingPhone,
    required this.paymentMethod,
    required this.billingSameAsShipping,
    required this.billingName,
    required this.billingTaxId,
    required this.billingPostalCode,
    required this.billingAddress,
    required this.idempotencyKey,
  });
}
