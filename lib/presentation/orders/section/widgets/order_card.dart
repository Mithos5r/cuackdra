import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_tokens.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/format.dart';
import '../../../../domain/order_domain.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../commons/order_status_meta.dart';
import '../../../commons/widgets/cuackdra_badge.dart';

class OrderCard extends StatelessWidget {
  final OrderListItemDomain order;
  final VoidCallback onTap;

  const OrderCard({super.key, required this.order, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final meta = orderStatusMeta(
      order.status,
      l10n.statusLabelInTransit,
      l10n.statusLabelPreparing,
      l10n.statusLabelDelivered,
      l10n.statusLabelCancelled,
    );

    return Material(
      color: AppColors.surfaceContainerLowest,
      borderRadius: BorderRadius.circular(AppRadius.xl),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.xl),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      l10n.orderCardLabel(order.label),
                      style: Theme.of(context).textTheme.titleSmall
                          ?.copyWith(fontWeight: FontWeight.w800),
                    ),
                  ),
                  CuackdraBadge(
                    label: meta.label,
                    icon: meta.icon,
                    style: switch (order.status) {
                      'in_transit' => BadgeStyle.cuack,
                      'delivered' => BadgeStyle.mint,
                      'cancelled' => BadgeStyle.pink,
                      _ => BadgeStyle.cuack,
                    },
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                formatDateTimeShort(order.createdAt),
                style: Theme.of(context).textTheme.labelSmall
                    ?.copyWith(color: AppColors.textMuted),
              ),
              if (order.status == 'in_transit') ...[
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  decoration: BoxDecoration(
                    color: AppColors.secondaryContainer,
                    borderRadius: BorderRadius.circular(AppRadius.md),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.near_me_outlined,
                        size: 20,
                        color: AppColors.onSecondaryContainer,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          l10n.trackingBanner,
                          style: Theme.of(context).textTheme.labelMedium
                              ?.copyWith(
                                color: AppColors.onSecondaryContainer,
                                fontWeight: FontWeight.w700,
                              ),
                        ),
                      ),
                      if (order.eta != null)
                        CuackdraBadge(
                          label: l10n.arrives(
                            '${relativeDay(order.eta!)} ${formatTime(order.eta!)}',
                          ),
                          style: BadgeStyle.dark,
                        ),
                    ],
                  ),
                ),
              ],
              const SizedBox(height: 12),
              Text(
                l10n.itemsInPackage(order.itemCount),
                style: Theme.of(context).textTheme.bodySmall
                    ?.copyWith(color: AppColors.textMuted),
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    formatCents(order.totalCents),
                    style: Theme.of(context).textTheme.titleLarge
                        ?.copyWith(fontWeight: FontWeight.w800),
                  ),
                  CuackdraBadge(
                    label: l10n.cuacksPlus(order.cuacksEarned),
                    icon: Icons.stars_outlined,
                    style: BadgeStyle.cuack,
                  ),
                ],
              ),
              const SizedBox(height: 14),
              if (order.status == 'cancelled')
                Row(
                  children: [
                    const Icon(
                      Icons.replay_outlined,
                      size: 18,
                      color: AppColors.error,
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        l10n.refundProcessed(formatCents(order.totalCents)),
                        style: Theme.of(context).textTheme.labelMedium
                            ?.copyWith(
                              color: AppColors.error,
                              fontWeight: FontWeight.w700,
                            ),
                      ),
                    ),
                  ],
                )
              else
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: onTap,
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.textPrimary,
                          side: const BorderSide(color: AppColors.warmBorder),
                          padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
                        ),
                        child: Text(l10n.viewDetail),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: FilledButton(
                        onPressed: onTap,
                        style: FilledButton.styleFrom(
                          backgroundColor: AppColors.primaryContainer,
                          foregroundColor: AppColors.textPrimary,
                          padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
                        ),
                        child: Text(
                          order.status == 'delivered'
                              ? l10n.orderRebuy
                              : l10n.trackOrder,
                        ),
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}
