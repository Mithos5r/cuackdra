import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_tokens.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/format.dart';
import '../../../../domain/cart_domain.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../commons/widgets/summary_row.dart';

/// Resumen del pedido dentro del carrito.
class CartOrderSummary extends StatelessWidget {
  final CartDomain cart;

  const CartOrderSummary({super.key, required this.cart});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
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
          Text(
            l10n.orderSummary,
            style: Theme.of(context).textTheme.titleMedium
                ?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 12),
          SummaryRow(
            label: l10n.subtotalProducts(cart.itemCount),
            value: formatCents(cart.totalCents),
          ),
          const SizedBox(height: 8),
          SummaryRow(
            label: l10n.shippingExpress,
            value: l10n.shippingFree,
            valueColor: AppColors.secondary,
          ),
          const Divider(height: 24, color: AppColors.warmBorder),
          SummaryRow(
            label: l10n.estimatedTotal,
            value: formatCents(cart.totalCents),
            bold: true,
          ),
          const SizedBox(height: 4),
          Text(
            l10n.estimatedTotalCaption,
            style: Theme.of(context).textTheme.labelSmall
                ?.copyWith(color: AppColors.textMuted),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Icon(
                Icons.stars_outlined,
                size: 18,
                color: AppColors.cuackYellowText,
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  l10n.cuacksToEarnLabel,
                  style: Theme.of(context).textTheme.bodySmall
                      ?.copyWith(color: AppColors.textMuted),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: AppColors.cuackYellow,
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                ),
                child: Text(
                  l10n.cuacksPlus(cart.totalCuackPoints),
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: AppColors.cuackYellowText,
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
