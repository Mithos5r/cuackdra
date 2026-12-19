import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_tokens.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../domain/profile_domain.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../commons/widgets/snackbars.dart';

class LoyaltyCard extends StatelessWidget {
  final LoyaltyCardDomain loyalty;

  const LoyaltyCard({super.key, required this.loyalty});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final percent = (loyalty.progress * 100).round();

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.periwinkle, AppColors.skyBlue],
        ),
        borderRadius: BorderRadius.circular(28),
        boxShadow: AppTheme.cardShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.workspace_premium, color: AppColors.textPrimary),
              const SizedBox(width: 8),
              Text(
                l10n.loyaltyTitle,
                style: Theme.of(context).textTheme.headlineSmall
                    ?.copyWith(fontWeight: FontWeight.w800),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            '${loyalty.cuacksAvailable}',
            style: Theme.of(context).textTheme.displayMedium
                ?.copyWith(fontWeight: FontWeight.w800),
          ),
          Text(
            l10n.cuacksAvailable,
            style: Theme.of(context).textTheme.bodyMedium
                ?.copyWith(color: AppColors.textPrimary),
          ),
          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.pill),
            child: LinearProgressIndicator(
              value: loyalty.progress,
              minHeight: 10,
              backgroundColor: Colors.white.withValues(alpha: 0.5),
              color: AppColors.primaryContainer,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            l10n.loyaltyProgress(percent, loyalty.rewardName),
            style: Theme.of(context).textTheme.bodySmall
                ?.copyWith(color: AppColors.textPrimary),
          ),
          const SizedBox(height: 12),
          Align(
            alignment: Alignment.centerRight,
            child: FilledButton(
              onPressed: () => showComingSoon(context),
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.textPrimary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),
              ),
              child: Text(l10n.redeemPoints),
            ),
          ),
        ],
      ),
    );
  }
}
