import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_tokens.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/format.dart';
import '../../../../domain/order_domain.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../commons/order_status_meta.dart';
import 'progress_steps.dart';

/// Tarjeta de estado del pedido con seguimiento en vivo (si aplica).
class OrderStatusCard extends StatelessWidget {
  final OrderListItemDomain order;

  const OrderStatusCard({super.key, required this.order});

  bool _supportsLiveTracking(String status) =>
      status == 'preparing' || status == 'in_transit';

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final eta = order.eta;
    final meta = orderStatusMeta(
      order.status,
      l10n.statusLabelInTransit,
      l10n.statusLabelPreparing,
      l10n.statusLabelDelivered,
      l10n.statusLabelCancelled,
    );

    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(AppRadius.xl),
        border: Border.all(color: AppColors.warmBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: AppColors.primaryContainer,
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                ),
                child: Row(
                  children: [
                    Icon(
                      meta.icon,
                      size: 14,
                      color: AppColors.onPrimaryContainer,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      meta.label,
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        color: AppColors.onPrimaryContainer,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              if (eta != null)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      l10n.estimatedArrival,
                      style: Theme.of(context).textTheme.labelSmall
                          ?.copyWith(color: AppColors.textMuted),
                    ),
                    Text(
                      '${relativeDay(eta)} ${formatTime(eta)}',
                      style: Theme.of(context).textTheme.labelMedium
                          ?.copyWith(fontWeight: FontWeight.w800),
                    ),
                  ],
                ),
            ],
          ),
          const SizedBox(height: 20),
          OrderProgressSteps(status: order.status),
          if (_supportsLiveTracking(order.status)) ...[
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context)
                      .showSnackBar(SnackBar(content: Text(l10n.trackLiveNow)));
                },
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.primaryContainer,
                  foregroundColor: AppColors.textPrimary,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                icon: const Icon(Icons.near_me_outlined),
                label: Text(l10n.trackLiveNow),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
