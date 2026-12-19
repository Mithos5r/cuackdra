import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/repositories/app_repository.dart';
import '../../../domain/order_domain.dart';
import '../../profile/riverpod/profile_provider.dart';

/// Estado de filtro por estado (null = "Todos").
final ordersFilterProvider = StateProvider<String?>((ref) => null);

/// Todo el historial: alimenta el banner de resumen y los contadores de los
/// tabs. Se pagina hasta recibir una página incompleta (con un límite de
/// seguridad para no encadenar peticiones sin fin) y se recarga al cambiar la
/// sesión.
final ordersAllProvider = FutureProvider<List<OrderListItemDomain>>((
  ref,
) async {
  ref.watch(isAuthenticatedProvider);
  final repository = ref.watch(appRepositoryProvider);
  const pageSize = 50;
  const maxPages = 20;
  final all = <OrderListItemDomain>[];
  for (var page = 0; page < maxPages; page++) {
    final items = await repository.getOrderList(
      page: page,
      pageSize: pageSize,
    );
    all.addAll(items);
    if (items.length < pageSize) break;
  }
  return List.unmodifiable(all);
});

/// Lista visible según [ordersFilterProvider]. Se deriva de forma síncrona de
/// [ordersAllProvider] para que cambiar el filtro no recargue la lista entera
/// (evita el parpadeo del tab al pasar por el estado `loading`). Conserva el
/// estado `AsyncValue` para no ocultar carga ni errores.
final ordersTabProvider =
    Provider<AsyncValue<List<OrderListItemDomain>>>((ref) {
      final status = ref.watch(ordersFilterProvider);
      return ref.watch(ordersAllProvider).whenData((all) {
        if (status == null) return all;
        return all
            .where((o) => o.status == status)
            .toList(growable: false);
      });
    });
