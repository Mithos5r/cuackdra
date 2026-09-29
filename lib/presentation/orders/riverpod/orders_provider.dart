import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/repositories/app_repository.dart';
import '../../../domain/order_domain.dart';
import '../../profile/riverpod/profile_provider.dart';

/// Estado de filtro por estado (null = "Todos").
final ordersFilterProvider = StateProvider<String?>((ref) => null);

/// Todo el historial: alimenta el banner de resumen y los contadores de los
/// tabs (el historial del usuario es pequeño). Se recarga al cambiar la sesión.
final ordersAllProvider = FutureProvider<List<OrderListItemDomain>>((
  ref,
) async {
  ref.watch(isAuthenticatedProvider);
  return ref.watch(appRepositoryProvider).getOrderList(page: 0, pageSize: 100);
});

/// Lista visible según [ordersFilterProvider]. Se deriva de forma síncrona de
/// [ordersAllProvider] para que cambiar el filtro no recargue la lista entera
/// (evita el parpadeo del tab al pasar por el estado `loading`).
final ordersTabProvider = Provider<List<OrderListItemDomain>>((ref) {
  final status = ref.watch(ordersFilterProvider);
  final all = ref.watch(ordersAllProvider).valueOrNull;
  if (all == null) return const <OrderListItemDomain>[];
  if (status == null) return all;
  return all.where((o) => o.status == status).toList(growable: false);
});
