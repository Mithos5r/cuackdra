import 'package:serverpod/serverpod.dart' hide Order;

import '../generated/protocol.dart';
import '../shared/server_user_utils.dart';

/// User-scoped order management.
class OrderEndpoint extends Endpoint {
  /// Converts the user's current cart into an order: snapshots the prices and
  /// Cuack points, empties the cart, increments `ordersMade` and credits
  /// `cuacksClub`. Throws [CuackServerException] with code `emptyCart` when the
  /// cart has no items.
  Future<OrderDetail> create(Session session) async {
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

    return OrderDetail(
      order: await _view(session, result.order, itemCount: result.itemCount),
      items: result.items,
      cuacksEarned: result.cuacksEarned,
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
    final itemCount =
        items.fold<int>(0, (sum, item) => sum + item.quantity);
    return OrderDetail(
      order: await _view(session, order, itemCount: itemCount),
      items: items,
      cuacksEarned: cuacksEarned,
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
      final itemCount =
          orderItems.fold<int>(0, (sum, o) => sum + o.quantity);
      items.add(await _view(session, order, itemCount: itemCount));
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
  }) async {
    return OrderView(
      id: order.id!,
      status: order.status,
      totalCents: order.totalCents,
      createdAt: order.createdAt,
      eta: order.eta,
      itemCount: itemCount,
      label: 'ORD-${order.id}',
    );
  }
}