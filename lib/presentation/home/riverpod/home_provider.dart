import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/repositories/app_repository.dart';
import '../../../domain/home_domain.dart';

final homeContentProvider = FutureProvider<HomeContentDomain>((ref) async {
  return ref.watch(appRepositoryProvider).getHomeContent();
});
