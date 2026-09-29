import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../shared/server_user_utils.dart';

/// User-scoped shopping cart management. Sin sesión el carrito se asocia a un
/// [anonymousId] generado por el cliente; al iniciar sesión [mergeGuestCart]
/// fusiona ese carrito con el del usuario.
class CartEndpoint extends Endpoint {
  /// Maximum units allowed per line item (add and update).
  static const int maxLineQuantity = 99;

  /// Resuelve el carrito vigente: el del usuario autenticado o, si no hay
  /// sesión, el asociado al [anonymousId] (creándolo si no existe).
  Future<Cart> _resolveCart(Session session, String? anonymousId) async {
    if (session.isUserSignedIn) {
      final user = await getServerUser(session);
      return ensureCartFor(session, user);
    }
    final id = _validatedAnonymousId(anonymousId);
    var cart = await Cart.db.findFirstRow(
      session,
      where: (t) => t.anonymousId.equals(id),
    );
    if (cart == null) {
      try {
        cart = await Cart.db.insertRow(session, Cart(anonymousId: id));
      } on DatabaseUniqueViolationException {
        // Perdimos una carrera de creación concurrente (dos peticiones con el
        // mismo anonymousId): el ganador ya insertó la fila, así que la
        // releemos para devolver exactamente ese carrito.
        cart = await Cart.db.findFirstRow(
          session,
          where: (t) => t.anonymousId.equals(id),
        );
        if (cart == null) rethrow;
      }
    }
    return cart;
  }

  String _validatedAnonymousId(String? anonymousId) {
    final id = anonymousId?.trim() ?? '';
    if (id.isEmpty || id.length > 64) {
      throw CuackServerException(code: 'anonymousIdRequired');
    }
    return id;
  }

  /// Silently ignores the [anonymousId] when the session is signed in.
  Future<CartView> getCart(Session session, {String? anonymousId}) async {
    final cart = await _resolveCart(session, anonymousId);
    return _view(session, cart);
  }

  /// Adds [quantity] of [productId] to the cart, or increments the quantity if
  /// the product is already present. Returns the updated cart.
  Future<CartView> addItem(
    Session session, {
    required int productId,
    required int quantity,
    String? anonymousId,
  }) async {
    if (quantity <= 0 || quantity > maxLineQuantity) {
      throw CuackServerException(code: 'invalidQuantity');
    }
    final cart = await _resolveCart(session, anonymousId);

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
      existing.quantity = _capped(existing.quantity + quantity);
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
    String? anonymousId,
  }) async {
    if (quantity < 0 || quantity > maxLineQuantity) {
      throw CuackServerException(code: 'invalidQuantity');
    }
    final cart = await _resolveCart(session, anonymousId);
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
  Future<CartView> removeItem(
    Session session,
    int cartItemId, {
    String? anonymousId,
  }) async {
    final cart = await _resolveCart(session, anonymousId);
    final item = await _ownedItem(session, cart, cartItemId);
    if (item == null) {
      throw CuackServerException(code: 'cartItemNotFound');
    }

    await CartItem.db.deleteRow(session, item);
    return _view(session, cart);
  }

  /// Empties the cart. Returns the updated (empty) cart.
  Future<CartView> clear(Session session, {String? anonymousId}) async {
    final cart = await _resolveCart(session, anonymousId);
    await CartItem.db.deleteWhere(
      session,
      where: (t) => t.cartId.equals(cart.id),
    );
    return _view(session, cart);
  }

  /// Migrates the guest cart identified by [anonymousId] into the cart of the
  /// signed-in user, summing quantities and deleting the guest cart. Returns
  /// the updated user cart.
  Future<CartView> mergeGuestCart(
    Session session, {
    required String anonymousId,
  }) async {
    final user = await getServerUser(session);
    final target = await ensureCartFor(session, user);
    final guestId = _validatedAnonymousId(anonymousId);

    await session.db.transaction((transaction) async {
      final guest = await Cart.db.findFirstRow(
        session,
        where: (t) => t.anonymousId.equals(guestId),
        transaction: transaction,
      );
      if (guest == null || guest.id == target.id) return;

      final guestItems = await CartItem.db.find(
        session,
        where: (t) => t.cartId.equals(guest.id),
        transaction: transaction,
      );
      for (final guestItem in guestItems) {
        final productId = guestItem.productId;
        final existing = await CartItem.db.findFirstRow(
          session,
          where: (t) =>
              t.cartId.equals(target.id) & t.productId.equals(productId),
          transaction: transaction,
        );
        if (existing == null) {
          await CartItem.db.insertRow(
            session,
            CartItem(
              cartId: target.id!,
              productId: productId,
              quantity: _capped(guestItem.quantity),
            ),
            transaction: transaction,
          );
        } else {
          existing.quantity = _capped(existing.quantity + guestItem.quantity);
          await CartItem.db.updateRow(
            session,
            existing,
            transaction: transaction,
          );
        }
      }

      await CartItem.db.deleteWhere(
        session,
        where: (t) => t.cartId.equals(guest.id),
        transaction: transaction,
      );
      await Cart.db.deleteRow(session, guest, transaction: transaction);
    });

    return _view(session, target);
  }

  int _capped(int quantity) =>
      quantity > maxLineQuantity ? maxLineQuantity : quantity;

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
