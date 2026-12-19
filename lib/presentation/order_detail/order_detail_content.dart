import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/theme/app_tokens.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/format.dart';
import '../../l10n/app_localizations.dart';
import '../commons/widgets/cuackdra/screen_app_bar.dart';
import '../commons/widgets/empty_state.dart';
import '../commons/widgets/error_state.dart';
import '../commons/widgets/skeleton.dart';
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
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: 2),
                decoration: BoxDecoration(
                  color: AppColors.primaryContainer,
                  borderRadius: BorderRadius.circular(AppRadius.pill),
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
        loading: () => const SkeletonList(itemCount: 4, itemHeight: 120),
        error: (_, error) => ErrorState(
          onRetry: () => ref.invalidate(orderDetailProvider(orderId)),
          message: errorMessageFor(l10n, error),
        ),
        data: (detail) {
          if (detail == null) {
            return EmptyState(
              icon: Icons.receipt_long_outlined,
              title: l10n.coOrderNotFound,
              subtitle: l10n.errorLoadingContent,
            );
          }
          return ListView.builder(
            padding: const EdgeInsets.all(AppSpacing.lg),
            itemCount: detail.items.length + 5,
            itemBuilder: (context, index) {
              if (index == 0) return OrderStatusCard(order: detail.order);
              if (index == 1) return const SizedBox(height: 16);
              if (index == 2) {
                return OrderSectionHeader(
                  icon: Icons.inventory_2_outlined,
                  title: l10n.articlesInPackage,
                  pill: l10n.packagesCount(detail.order.itemCount),
                );
              }
              if (index == 3) return const SizedBox(height: 10);
              final itemIndex = index - 4;
              if (itemIndex < detail.items.length) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: OrderItemTile(item: detail.items[itemIndex]),
                );
              }
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 6),
                  CuacksEarnedBanner(cuacks: detail.cuacksEarned),
                  const SizedBox(height: 16),
                  OrderPaymentSummary(order: detail.order, items: detail.items),
                  const SizedBox(height: 24),
                ],
              );
            },
          );
        },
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
