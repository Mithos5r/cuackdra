import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/repositories/app_repository.dart';
import '../../../domain/order_domain.dart';

final orderDetailProvider = FutureProvider.autoDispose
    .family<OrderDetailDomain?, int>((ref, orderId) async {
      return ref.watch(appRepositoryProvider).getOrderDetail(orderId);
    });
