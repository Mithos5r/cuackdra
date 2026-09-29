import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/theme/app_colors.dart';
import '../../core/utils/format.dart';
import '../../l10n/app_localizations.dart';
import '../commons/widgets/cuackdra/screen_app_bar.dart';
import '../commons/widgets/error_state.dart';
import 'riverpod/order_detail_provider.dart';
import 'section/widgets/action_bar.dart';
import 'section/widgets/cuacks_banner.dart';
import 'section/widgets/order_item_tile.dart';
import 'section/widgets/payment_summary.dart';
import 'section/widgets/section_header.dart';
import 'section/widgets/status_card.dart';

class OrderDetailContent extends ConsumerWidget {
  final int orderId;

  const OrderDetailContent({super.key, required this.orderId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final detailAsync = ref.watch(orderDetailProvider(orderId));

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CuackdraAppBar(
        titleWidget: Row(
          children: [
            Text(l10n.orderDetailTitle),
            if (detailAsync.valueOrNull case final detail?) ...[
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: AppColors.primaryContainer,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  '#${detail.order.label}',
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: AppColors.onPrimaryContainer,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ],
        ),
        subtitle: detailAsync.valueOrNull != null
            ? l10n.orderCreated(
                formatDateTimeShort(detailAsync.valueOrNull!.order.createdAt),
              )
            : null,
        actions: [
          IconButton(
            onPressed: () => _snack(context, l10n.receiptShare),
            icon: const Icon(Icons.receipt_long_outlined),
            tooltip: l10n.receiptShare,
          ),
          IconButton(
            onPressed: () => _snack(context, l10n.helpContactSupport),
            icon: const Icon(Icons.help_outline),
            tooltip: l10n.helpContactSupport,
          ),
        ],
      ),
      body: detailAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, error) => ErrorState(
          onRetry: () => ref.invalidate(orderDetailProvider(orderId)),
          message: errorMessageFor(l10n, error),
        ),
        data: (detail) => detail == null
            ? Center(
                child: Text(
                  l10n.productUnavailable,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              )
            : ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  OrderStatusCard(order: detail.order),
                  const SizedBox(height: 16),
                  OrderSectionHeader(
                    icon: Icons.inventory_2_outlined,
                    title: l10n.articlesInPackage,
                    pill: l10n.packagesCount(detail.order.itemCount),
                  ),
                  const SizedBox(height: 10),
                  ...detail.items.map(
                    (item) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: OrderItemTile(item: item),
                    ),
                  ),
                  const SizedBox(height: 6),
                  CuacksEarnedBanner(cuacks: detail.cuacksEarned),
                  const SizedBox(height: 16),
                  OrderPaymentSummary(order: detail.order, items: detail.items),
                  const SizedBox(height: 24),
                ],
              ),
      ),
      bottomNavigationBar: switch (detailAsync.valueOrNull) {
        final detail? => OrderActionBar(
          status: detail.order.status,
          items: detail.items,
          onSupport: () => _snack(context, l10n.supportCuack),
        ),
        _ => null,
      },
    );
  }

  void _snack(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }
}
