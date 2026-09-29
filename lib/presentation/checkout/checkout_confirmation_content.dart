import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/router/app_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/format.dart';
import '../../domain/order_domain.dart';
import '../../l10n/app_localizations.dart';
import '../commons/widgets/cuackdra/screen_app_bar.dart';
import 'section/widgets/transfer_info_card.dart';

/// Confirmación de compra tras el checkout: resumen del pedido creado e
/// instrucciones según el método de pago (tarjeta vs transferencia IBAN).
class CheckoutConfirmationContent extends StatelessWidget {
  final OrderDetailDomain? order;

  const CheckoutConfirmationContent({super.key, this.order});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final order = this.order;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CuackdraAppBar(
        title: l10n.coConfirmationTitle,
        subtitle: l10n.coConfirmationSubtitle,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: order == null
            ? _missingOrder(context, l10n)
            : Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 12),
                  const Icon(
                    Icons.check_circle,
                    size: 72,
                    color: AppColors.emerald,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    l10n.coSuccessTitle,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineSmall
                        ?.copyWith(fontWeight: FontWeight.w900),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    order.shippingInfo?.paymentMethod == 'transfer'
                        ? l10n.coSuccessSubtitlePending(order.order.label)
                        : l10n.coSuccessSubtitle(order.order.label),
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium
                        ?.copyWith(color: AppColors.textMuted),
                  ),
                  const SizedBox(height: 20),
                  _summaryCard(context, l10n, order),
                  if (shipping != null) ...[
                    const SizedBox(height: 12),
                    _deliveryRow(context, l10n),
                  ],
                  const SizedBox(height: 12),
                  if (order.shippingInfo?.paymentMethod == 'transfer')
                    _transferCard(context, l10n, order)
                  else
                    _cardPaidRow(context, l10n),
                  const SizedBox(height: 28),
                  FilledButton(
                    onPressed: () => context.push(
                      AppRoutes.orders,
                      extra: OrdersOrigin.fromCheckout,
                    ),
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.primaryContainer,
                      foregroundColor: AppColors.onPrimaryContainer,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: Text(
                      l10n.coViewOrders,
                      style: const TextStyle(fontWeight: FontWeight.w800),
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextButton(
                    onPressed: () => context.go(AppRoutes.home),
                    child: Text(
                      l10n.coBackHome,
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  ShippingInfoDomain? get shipping => order?.shippingInfo;

  Widget _summaryCard(
    BuildContext context,
    AppLocalizations l10n,
    OrderDetailDomain order,
  ) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        border: Border.all(
          color: AppColors.outlineVariant.withValues(alpha: 0.3),
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.receipt_long_outlined, color: AppColors.primary),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  order.order.label,
                  style: Theme.of(context).textTheme.titleMedium
                      ?.copyWith(fontWeight: FontWeight.w900),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Text(
                  l10n.coSubtotal(order.order.itemCount),
                  style: Theme.of(context).textTheme.bodyMedium
                      ?.copyWith(color: AppColors.textMuted),
                ),
              ),
              Text(
                formatCents(order.order.totalCents),
                style: Theme.of(context).textTheme.titleMedium
                    ?.copyWith(fontWeight: FontWeight.w800),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Text(
                  l10n.cuacksToEarnLabel,
                  style: Theme.of(context).textTheme.bodyMedium
                      ?.copyWith(color: AppColors.textMuted),
                ),
              ),
              Text(
                l10n.coSuccessCuacks(order.cuacksEarned),
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _deliveryRow(BuildContext context, AppLocalizations l10n) {
    final shipping = this.shipping!;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Icon(
            Icons.local_shipping_outlined,
            size: 18,
            color: AppColors.secondary,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              l10n.coSuccessDelivery(shipping.city),
              style: Theme.of(context).textTheme.bodyMedium
                  ?.copyWith(fontWeight: FontWeight.w600),
            ),
          ),
          Text(
            shipping.postalCode,
            style: Theme.of(context).textTheme.bodySmall
                ?.copyWith(color: AppColors.textMuted),
          ),
        ],
      ),
    );
  }

  Widget _cardPaidRow(BuildContext context, AppLocalizations l10n) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: AppColors.mintContainer,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          const Text('🦆', style: TextStyle(fontSize: 20)),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              l10n.coPaymentCardSuccess,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.mintText,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _transferCard(
    BuildContext context,
    AppLocalizations l10n,
    OrderDetailDomain order,
  ) {
    final shipping = order.shippingInfo!;
    final concept = shipping.transferConcept(order.order.label);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        border: Border.all(color: AppColors.secondary.withValues(alpha: 0.2)),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.coPaymentTransferTitle,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
              color: AppColors.secondary,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            l10n.coPaymentTransferBody(
              order.order.label,
              formatCents(order.order.totalCents),
            ),
            style: Theme.of(context).textTheme.bodySmall
                ?.copyWith(color: AppColors.onSurfaceVariant, height: 1.5),
          ),
          const SizedBox(height: 12),
          TransferInfoCard(
            label: l10n.coIbanLabel,
            text: l10n.coIbanCode,
            caption: l10n.coIbanBank,
            copyValue: l10n.coIbanCode,
            copyTooltip: l10n.coIbanCopy,
            copySnack: l10n.coIbanCopied,
          ),
          const SizedBox(height: 10),
          TransferInfoCard(
            label: l10n.coConceptLabel,
            text: concept,
            copyValue: concept,
            copyTooltip: l10n.coConceptCopy,
            copySnack: l10n.coConceptCopied,
          ),
        ],
      ),
    );
  }

  Widget _missingOrder(BuildContext context, AppLocalizations l10n) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const SizedBox(height: 120),
        const Icon(Icons.error_outline, size: 48, color: AppColors.error),
        const SizedBox(height: 12),
        Text(
          l10n.coSubmitEmptyCart,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: 16),
        FilledButton(
          onPressed: () => context.go(AppRoutes.home),
          child: Text(l10n.coBackHome),
        ),
      ],
    );
  }
}
