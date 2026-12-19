import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_tokens.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/format.dart';
import '../../../../domain/cart_domain.dart';
import '../../../../l10n/app_localizations.dart';

/// Sección 4: Resumen del pedido con artículos, totales, IVA y Cuacks.
class CheckoutOrderSummaryWidget extends StatelessWidget {
  final CartDomain cart;

  const CheckoutOrderSummaryWidget({super.key, required this.cart});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final total = formatCents(cart.totalCents);
    final iva = formatCents((cart.totalCents * 21 / 100).round());

    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        border: Border.all(
          color: AppColors.outlineVariant.withValues(alpha: 0.3),
        ),
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _badge(context, Icons.shopping_cart_checkout),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  l10n.coSummaryTitle,
                  style: Theme.of(context).textTheme.titleSmall
                      ?.copyWith(fontWeight: FontWeight.w800),
                ),
              ),
              TextButton(
                onPressed: () => Navigator.maybePop(context),
                child: Text(
                  l10n.coEditCart,
                  style: const TextStyle(
                    color: AppColors.secondary,
                    fontWeight: FontWeight.w700,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ...cart.items.map((item) => _itemTile(context, l10n, item)),
          const Divider(height: 20),
          _row(
            context,
            l10n.coSubtotal(cart.itemCount),
            formatCents(cart.totalCents),
          ),
          const SizedBox(height: 4),
          _row(
            context,
            l10n.coShippingCost,
            l10n.coShippingFree,
            valueColor: AppColors.secondary,
            valueBold: true,
          ),
          const SizedBox(height: 4),
          _row(context, l10n.coVatIncluded, iva),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.only(top: 10),
            decoration: const BoxDecoration(
              border: Border(
                top: BorderSide(color: AppColors.outlineVariant, width: 0.3),
              ),
            ),
            child: Row(
              children: [
                Text(
                  l10n.coTotalLabel,
                  style: Theme.of(context).textTheme.titleSmall
                      ?.copyWith(fontWeight: FontWeight.w800),
                ),
                const Spacer(),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      total,
                      style: Theme.of(context).textTheme.titleLarge
                          ?.copyWith(fontWeight: FontWeight.w900),
                    ),
                    Text(
                      l10n.coCuacksClubBadge(cart.totalCuackPoints),
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _itemTile(
    BuildContext context,
    AppLocalizations l10n,
    CartItemDomain item,
  ) {
    final p = item.product;
    final price = formatCents(item.lineTotalCents);
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.sm),
        decoration: BoxDecoration(
          color: AppColors.surfaceContainerLow.withValues(alpha: 0.7),
          borderRadius: BorderRadius.circular(AppRadius.sm),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(AppRadius.sm),
              child: Image.network(
                p.imageUrl,
                width: 44,
                height: 44,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => Container(
                  width: 44,
                  height: 44,
                  color: AppColors.surfaceContainer,
                  child: const Icon(
                    Icons.image_not_supported_outlined,
                    size: 20,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    p.name,
                    style: Theme.of(context).textTheme.bodySmall
                        ?.copyWith(fontWeight: FontWeight.w700),
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    l10n.coItemLineMeta(item.quantity, p.series),
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontSize: 12,
                      color: AppColors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            Text(
              price,
              style: Theme.of(context).textTheme.bodySmall
                  ?.copyWith(fontWeight: FontWeight.w700),
            ),
          ],
        ),
      ),
    );
  }

  Widget _row(
    BuildContext context,
    String label,
    String value, {
    Color? valueColor,
    bool valueBold = false,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall
              ?.copyWith(color: AppColors.onSurfaceVariant),
        ),
        Text(
          value,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: valueColor,
            fontWeight: valueBold ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _badge(BuildContext context, IconData icon) => Container(
    width: 32,
    height: 32,
    decoration: BoxDecoration(
      color: AppColors.surfaceContainerHigh,
      shape: BoxShape.circle,
    ),
    child: Icon(icon, size: 16, color: AppColors.onSurface),
  );
}
