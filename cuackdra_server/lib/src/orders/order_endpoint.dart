import 'package:serverpod/serverpod.dart' hide Order;

import '../generated/protocol.dart';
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
  }) async {
    final user = await getServerUser(session);
    final cart = await ensureCartFor(session, user);

    final rows = await CartItem.db.find(
      session,
      where: (t) => t.cartId.equals(cart.id),
      include: CartItem.include(product: Product.include()),
    );
    if (rows.isEmpty) {
      throw CuackServerException(code: 'emptyCart');
    }

    final result = await session.db.transaction((transaction) async {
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
}
