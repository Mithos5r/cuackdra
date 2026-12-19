import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/theme/app_colors.dart';
import '../../l10n/app_localizations.dart';
import '../commons/widgets/error_state.dart';
import '../commons/widgets/skeleton.dart';
import 'riverpod/home_provider.dart';
import 'section/widgets/home_body.dart';

class HomeContent extends ConsumerWidget {
  const HomeContent({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final content = ref.watch(homeContentProvider);

    return content.when(
      loading: () => const Scaffold(
        backgroundColor: AppColors.background,
        body: SafeArea(child: SkeletonHome()),
      ),
      error: (_, error) => Scaffold(
        backgroundColor: AppColors.background,
        body: ErrorState(
          onRetry: () => ref.invalidate(homeContentProvider),
          message: errorMessageFor(l10n, error),
        ),
      ),
      data: (domain) => HomeBody(domain: domain),
    );
  }
}
