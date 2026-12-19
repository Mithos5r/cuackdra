import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_tokens.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../l10n/app_localizations.dart';

/// Banner del Club Cuackdra VIP con los Cuacks acumulables.
class CheckoutGamificationBanner extends StatelessWidget {
  final int cuackPoints;

  const CheckoutGamificationBanner({super.key, required this.cuackPoints});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [
            AppColors.primaryContainer.withValues(alpha: 0.2),
            AppColors.surfaceContainerLow,
            AppColors.secondaryContainer.withValues(alpha: 0.25),
          ],
        ),
        border: Border.all(
          color: AppColors.primaryContainer.withValues(alpha: 0.4),
        ),
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.primaryContainer,
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: const Text('🦆', style: TextStyle(fontSize: 20)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.coClubTitle,
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: AppColors.onSurface,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.8,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  l10n.coClubEarn(cuackPoints),
                  style: Theme.of(context).textTheme.bodySmall
                      ?.copyWith(color: AppColors.onSurfaceVariant),
                ),
              ],
            ),
          ),
          Icon(Icons.verified, color: AppColors.primary, size: 20),
        ],
      ),
    );
  }
}
