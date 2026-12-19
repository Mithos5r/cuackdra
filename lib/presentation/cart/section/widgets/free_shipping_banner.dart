import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_tokens.dart';
import '../../../../core/config/app_constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/format.dart';
import '../../../../domain/cart_domain.dart';
import '../../../../l10n/app_localizations.dart';

/// Banner de envío gratis según el total del carrito.
class FreeShippingBanner extends StatelessWidget {
  final CartDomain cart;

  const FreeShippingBanner({super.key, required this.cart});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    const thresholdCents = AppConstants.freeShippingThresholdCents;
    final achieved = cart.totalCents >= thresholdCents;
    final progress = (cart.totalCents / thresholdCents).clamp(0.0, 1.0);

    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.primaryContainer, AppColors.primaryFixed],
        ),
        borderRadius: BorderRadius.circular(AppRadius.xl),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.freeShippingAchieved,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    color: AppColors.onPrimaryContainer,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerLowest,
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                ),
                child: Text(
                  l10n.shippingReached,
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: AppColors.onPrimaryContainer,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.pill),
            child: LinearProgressIndicator(
              value: achieved ? 1 : progress,
              minHeight: 8,
              backgroundColor: AppColors.surfaceContainerLowest,
              valueColor: const AlwaysStoppedAnimation(
                AppColors.onPrimaryContainer,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            l10n.freeShippingCaption(formatCents(thresholdCents)),
            style: Theme.of(context).textTheme.bodySmall
                ?.copyWith(color: AppColors.onPrimaryContainer),
          ),
        ],
      ),
    );
  }
}
