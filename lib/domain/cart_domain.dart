import 'product.dart';

/// Línea del carrito: producto completo + cantidad + importe.
class CartItemDomain {
  final int cartItemId;
  final Product product;
  final int quantity;
  final int lineTotalCents;

  const CartItemDomain({
    required this.cartItemId,
    required this.product,
    required this.quantity,
    required this.lineTotalCents,
  });

  double get lineTotal => lineTotalCents / 100;
}

/// Vista completa del carrito activo.
class CartDomain {
  final List<CartItemDomain> items;
  final int totalCents;
  final int itemCount;

  const CartDomain({
    required this.items,
    required this.totalCents,
    required this.itemCount,
  });

  double get total => totalCents / 100;

  int get totalCuackPoints => items.fold<int>(
    0,
    (sum, item) => sum + item.product.cuackPoints * item.quantity,
  );
}
