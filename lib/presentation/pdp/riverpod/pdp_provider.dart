import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/repositories/app_repository.dart';
import '../../../domain/pdp_domain.dart';

final pdpProductProvider = FutureProvider.autoDispose
    .family<PdpContentDomain?, String>((ref, productId) async {
      return ref.watch(appRepositoryProvider).getProductDetail(productId);
    });

final pdpQuantityProvider = StateProvider.family<int, String>(
  (ref, productId) => 1,
);
