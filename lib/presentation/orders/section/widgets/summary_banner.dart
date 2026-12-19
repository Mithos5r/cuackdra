import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_tokens.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../l10n/app_localizations.dart';

/// Banner de resumen del historial de pedidos.
class OrdersSummaryBanner extends StatelessWidget {
  final int total;
  final int inTransit;
  final int cuacks;

  const OrdersSummaryBanner({
    super.key,
    required this.total,
    required this.inTransit,
    required this.cuacks,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Container(
      margin: const EdgeInsets.all(AppSpacing.lg),
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.primaryContainer,
        borderRadius: BorderRadius.circular(AppRadius.xl),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.ordersRegistered(total),
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: AppColors.onPrimaryContainer,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      l10n.ordersInTransit(inTransit),
                      style: Theme.of(context).textTheme.bodySmall
                          ?.copyWith(color: AppColors.onPrimaryContainer),
                    ),
                  ],
                ),
              ),
              Container(
                width: 48,
                height: 48,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.onPrimaryContainer,
                ),
                child: const Icon(
                  Icons.local_shipping_outlined,
                  size: 26,
                  color: AppColors.primaryContainer,
                ),
              ),
            ],
          ),
          const Divider(height: 24, color: AppColors.onPrimaryContainer),
          Row(
            children: [
              const Icon(
                Icons.toll_outlined,
                size: 18,
                color: AppColors.onPrimaryContainer,
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  '${l10n.redeemPoints}:',
                  style: Theme.of(context).textTheme.labelMedium
                      ?.copyWith(color: AppColors.onPrimaryContainer),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: AppColors.onPrimaryContainer,
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                ),
                child: Text(
                  l10n.cuacksEarnedOrders(cuacks),
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: AppColors.primaryContainer,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
