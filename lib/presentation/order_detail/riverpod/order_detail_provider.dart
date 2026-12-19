import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/repositories/app_repository.dart';
import '../../../domain/order_domain.dart';

final orderDetailProvider = FutureProvider.autoDispose
    .family<OrderDetailDomain?, int>((ref, orderId) async {
      // Un id inválido (p. ej. ruta manipulada) se trata como "no encontrado"
      // sin llamar al servidor con un id que no existe.
      if (orderId <= 0) return null;
      return ref.watch(appRepositoryProvider).getOrderDetail(orderId);
    });
