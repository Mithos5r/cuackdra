import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/repositories/app_repository.dart';
import '../../../domain/store_event.dart';
import '../../favorites/riverpod/favorites_provider.dart';
import '../../home/riverpod/home_provider.dart';
import '../../order_detail/riverpod/order_detail_provider.dart';
import '../../orders/riverpod/orders_provider.dart';
import '../../pdp/riverpod/pdp_provider.dart';
import '../../profile/riverpod/profile_provider.dart';
import 'favorites_provider.dart';

/// Mantiene la UI en sincronía con los cambios en vivo del almacén. Escucha el
/// stream de la capa de datos y, según el evento, invalida los providers
/// afectados para que se recarguen solos (catálogo, favoritos, pedidos y
/// perfil). En modo mock el stream nunca emite, así que es un no-op.
final storeEventsSyncProvider = Provider<bool>((ref) {
  final subscription = ref.watch(appRepositoryProvider).storeEvents.listen(
    (event) => _invalidateFor(ref, event),
    onError: (_) {
      // No rompemos la app si un stream muere (p. ej. sesión expirada); los
      // providers ya poblados siguen sirviendo datos.
    },
  );
  ref.onDispose(subscription.cancel);
  return true;
});

void _invalidateFor(Ref ref, StoreEvent event) {
  for (final target in storeUpdateTargets(event)) {
    switch (target) {
      case StoreUpdateTarget.home:
        ref.invalidate(homeContentProvider);
      case StoreUpdateTarget.pdp:
        if (event.productId != null) {
          ref.invalidate(pdpProductProvider(event.productId!));
        }
      case StoreUpdateTarget.favorites:
        ref.invalidate(favoriteProductIdsProvider);
        ref.invalidate(favoriteProductsProvider);
      case StoreUpdateTarget.orders:
        ref.invalidate(ordersAllProvider);
      case StoreUpdateTarget.orderDetail:
        if (event.orderId != null) {
          ref.invalidate(orderDetailProvider(event.orderId!));
        }
      case StoreUpdateTarget.profile:
        ref.invalidate(profileContentProvider);
    }
  }
}