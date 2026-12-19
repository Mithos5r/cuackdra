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
  // El contenedor se captura antes del await para poder invalidar aunque el
  // widget que inició la acción ya no esté montado.
  final container = ProviderScope.containerOf(ref.context, listen: false);
  final repository = ref.read(appRepositoryProvider);
  try {
    await repository.addToCart(productId, quantity);
  } finally {
    container.invalidate(cartViewProvider);
  }
}

Future<void> updateCartItemQuantity(
  WidgetRef ref,
  int cartItemId,
  int quantity,
) async {
  final container = ProviderScope.containerOf(ref.context, listen: false);
  final repository = ref.read(appRepositoryProvider);
  try {
    await repository.updateCartItemQuantity(cartItemId, quantity);
  } finally {
    container.invalidate(cartViewProvider);
  }
}

Future<void> removeCartItem(WidgetRef ref, int cartItemId) async {
  final container = ProviderScope.containerOf(ref.context, listen: false);
  final repository = ref.read(appRepositoryProvider);
  try {
    await repository.removeCartItem(cartItemId);
  } finally {
    container.invalidate(cartViewProvider);
  }
}

Future<void> clearCart(WidgetRef ref) async {
  final container = ProviderScope.containerOf(ref.context, listen: false);
  final repository = ref.read(appRepositoryProvider);
  try {
    await repository.clearCart();
  } finally {
    container.invalidate(cartViewProvider);
  }
}
