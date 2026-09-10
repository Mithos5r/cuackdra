import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../shared/server_user_utils.dart';

/// User-scoped shopping cart management.
class CartEndpoint extends Endpoint {
  /// Maximum units allowed per line item (add and update).
  static const int maxLineQuantity = 99;
  /// Returns the current cart with line items and totals.
  Future<CartView> getCart(Session session) async {
    final user = await getServerUser(session);
    final cart = await ensureCartFor(session, user);
    return _view(session, cart);
  }

  /// Adds [quantity] of [productId] to the cart, or increments the quantity if
  /// the product is already present. Returns the updated cart.
  Future<CartView> addItem(
    Session session, {
    required int productId,
    required int quantity,
  }) async {
    if (quantity <= 0 || quantity > maxLineQuantity) {
      throw CuackServerException(code: 'invalidQuantity');
    }
    final user = await getServerUser(session);
    final cart = await ensureCartFor(session, user);

    final existing = await CartItem.db.findFirstRow(
      session,
      where: (t) => t.cartId.equals(cart.id) & t.productId.equals(productId),
    );
    if (existing == null) {
      await CartItem.db.insertRow(
        session,
        CartItem(cartId: cart.id!, productId: productId, quantity: quantity),
      );
    } else {
      existing.quantity += quantity;
      await CartItem.db.updateRow(session, existing);
    }
    return _view(session, cart);
  }

  /// Sets the quantity of the given line item; a quantity of `0` removes it.
  /// Returns the updated cart.
  Future<CartView> updateQuantity(
    Session session, {
    required int cartItemId,
    required int quantity,
  }) async {
    if (quantity < 0 || quantity > maxLineQuantity) {
      throw CuackServerException(code: 'invalidQuantity');
    }
    final user = await getServerUser(session);
    final cart = await ensureCartFor(session, user);
    final item = await _ownedItem(session, cart, cartItemId);
    if (item == null) {
      throw CuackServerException(code: 'cartItemNotFound');
    }

    if (quantity == 0) {
      await CartItem.db.deleteRow(session, item);
    } else {
      item.quantity = quantity;
      await CartItem.db.updateRow(session, item);
    }
    return _view(session, cart);
  }

  /// Removes a line item from the cart. Returns the updated cart.
  Future<CartView> removeItem(Session session, int cartItemId) async {
    final user = await getServerUser(session);
    final cart = await ensureCartFor(session, user);
    final item = await _ownedItem(session, cart, cartItemId);
    if (item == null) {
      throw CuackServerException(code: 'cartItemNotFound');
    }

    await CartItem.db.deleteRow(session, item);
    return _view(session, cart);
  }

  /// Empties the cart. Returns the updated (empty) cart.
  Future<CartView> clear(Session session) async {
    final user = await getServerUser(session);
    final cart = await ensureCartFor(session, user);
    await CartItem.db.deleteWhere(
      session,
      where: (t) => t.cartId.equals(cart.id),
    );
    return _view(session, cart);
  }

  Future<CartItem?> _ownedItem(
    Session session,
    Cart cart,
    int cartItemId,
  ) async {
    return CartItem.db.findFirstRow(
      session,
      where: (t) => t.id.equals(cartItemId) & t.cartId.equals(cart.id),
    );
  }

  Future<CartView> _view(Session session, Cart cart) async {
    final rows = await CartItem.db.find(
      session,
      where: (t) => t.cartId.equals(cart.id),
      include: CartItem.include(product: Product.include()),
    );

    var totalCents = 0;
    var itemCount = 0;
    final items = <CartItemView>[];
    for (final row in rows) {
      final product = row.product;
      if (product == null) continue;
      final lineTotal = product.priceCents * row.quantity;
      totalCents += lineTotal;
      itemCount += row.quantity;
      items.add(
        CartItemView(
          cartItemId: row.id!,
          product: product,
          quantity: row.quantity,
          lineTotalCents: lineTotal,
        ),
      );
    }
    return CartView(
      items: items,
      totalCents: totalCents,
      itemCount: itemCount,
    );
  }
}