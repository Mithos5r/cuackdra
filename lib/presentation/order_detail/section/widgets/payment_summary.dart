import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_tokens.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/format.dart';
import '../../../../domain/order_domain.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../commons/widgets/summary_row.dart';

/// Resumen de pagos del pedido (subtotal, envío y total).
class OrderPaymentSummary extends StatelessWidget {
  final OrderListItemDomain order;
  final List<OrderItemDomain> items;

  const OrderPaymentSummary({
    super.key,
    required this.order,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final subtotal = items.fold<int>(
      0,
      (sum, i) => sum + i.unitPriceCents * i.quantity,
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
              const Icon(
                Icons.credit_card_outlined,
                size: 20,
                color: AppColors.textPrimary,
              ),
              const SizedBox(width: 8),
              Text(
                l10n.paymentSummary,
                style: Theme.of(context).textTheme.titleMedium
                    ?.copyWith(fontWeight: FontWeight.w800),
              ),
            ],
          ),
          const SizedBox(height: 12),
          SummaryRow(
            label: l10n.subtotalArticles(order.itemCount),
            value: formatCents(subtotal),
          ),
          const SizedBox(height: 8),
          SummaryRow(
            label: l10n.expressShipping,
            value: l10n.shippingFree,
            valueColor: AppColors.secondary,
          ),
          const Divider(height: 24, color: AppColors.warmBorder),
          SummaryRow(
            label: l10n.totalPaid,
            value: formatCents(order.totalCents),
            bold: true,
          ),
          const SizedBox(height: 4),
          Text(
            l10n.taxesIncluded,
            style: Theme.of(context).textTheme.labelSmall
                ?.copyWith(color: AppColors.textMuted),
          ),
        ],
      ),
    );
  }
}
