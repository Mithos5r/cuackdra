import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_tokens.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../l10n/app_localizations.dart';

/// Banner de cuacks acumulados en el pedido.
class CuacksEarnedBanner extends StatelessWidget {
  final int cuacks;

  const CuacksEarnedBanner({super.key, required this.cuacks});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [AppColors.cuackYellow, AppColors.primaryFixed],
        ),
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.surfaceContainerLowest,
            ),
            child: const Icon(
              Icons.stars_outlined,
              color: AppColors.cuackYellowText,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.cuacksAccumulatedTitle,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    color: AppColors.cuackYellowText,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Text(
                  l10n.cuacksAccumulatedSubtitle,
                  style: Theme.of(context).textTheme.labelSmall
                      ?.copyWith(color: AppColors.cuackYellowText),
                ),
              ],
            ),
          ),
          Text(
            l10n.cuacksPlus(cuacks),
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: AppColors.cuackYellowText,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}
