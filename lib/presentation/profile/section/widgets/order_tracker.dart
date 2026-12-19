import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_tokens.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../domain/profile_domain.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../commons/widgets/snackbars.dart';

class OrderTracker extends StatelessWidget {
  final OrderDomain order;

  const OrderTracker({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(AppRadius.xl),
        border: Border.all(color: AppColors.warmBorder),
        boxShadow: AppTheme.cardShadow,
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: const BoxDecoration(
              color: AppColors.mintContainer,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.local_shipping, color: AppColors.mintText),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  order.status,
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: AppColors.mintText,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Text(
                  l10n.orderDelivery(order.eta),
                  style: Theme.of(context).textTheme.bodyMedium
                      ?.copyWith(fontWeight: FontWeight.w600),
                ),
                Text(
                  order.id,
                  style: Theme.of(context).textTheme.labelSmall
                      ?.copyWith(color: AppColors.textMuted),
                ),
              ],
            ),
          ),
          OutlinedButton(
            onPressed: () => showComingSoon(context),
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.textPrimary,
              side: const BorderSide(color: AppColors.warmBorder),
              shape: const StadiumBorder(),
            ),
            child: Text(l10n.trackOrder),
          ),
        ],
      ),
    );
  }
}
