import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/repositories/app_repository.dart';
import '../../../domain/cart_domain.dart';
import '../../profile/riverpod/profile_provider.dart';

/// Vista completa del carrito activo. Observa la sesión: al iniciar o cerrar
/// sesión se recarga automáticamente (carrito de invitado vs carrito de usuario).
final cartViewProvider = FutureProvider<CartDomain>((ref) async {
  ref.watch(isAuthenticatedProvider);
  return ref.watch(appRepositoryProvider).getCartView();
});

/// Añade un producto al carrito y refresca [cartViewProvider]. Es el único
/// punto de entrada para "añadir al carrito" desde los widgets.
Future<void> addToCartProduct(
  WidgetRef ref,
  String productId,
  int quantity,
) async {
  await ref.read(appRepositoryProvider).addToCart(productId, quantity);
  ref.invalidate(cartViewProvider);
}

Future<void> updateCartItemQuantity(
  WidgetRef ref,
  int cartItemId,
  int quantity,
) async {
  await ref
      .read(appRepositoryProvider)
      .updateCartItemQuantity(cartItemId, quantity);
  ref.invalidate(cartViewProvider);
}

Future<void> removeCartItem(WidgetRef ref, int cartItemId) async {
  await ref.read(appRepositoryProvider).removeCartItem(cartItemId);
  ref.invalidate(cartViewProvider);
}

Future<void> clearCart(WidgetRef ref) async {
  await ref.read(appRepositoryProvider).clearCart();
  ref.invalidate(cartViewProvider);
}
