import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/theme/app_colors.dart';
import '../commons/widgets/error_state.dart';
import 'riverpod/home_provider.dart';
import 'section/widgets/home_body.dart';

class HomeContent extends ConsumerWidget {
  const HomeContent({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final content = ref.watch(homeContentProvider);

    return content.when(
      loading: () => const Scaffold(
        backgroundColor: AppColors.background,
        body: Center(child: CircularProgressIndicator()),
      ),
      error: (_, _) => Scaffold(
        backgroundColor: AppColors.background,
        body: ErrorState(onRetry: () => ref.invalidate(homeContentProvider)),
      ),
      data: (domain) => HomeBody(domain: domain),
    );
  }
}
