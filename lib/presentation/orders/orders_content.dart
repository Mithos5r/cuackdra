import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/app_tokens.dart';
import '../../core/router/app_router.dart';
import '../../domain/order_domain.dart';
import '../../core/theme/app_colors.dart';
import '../../l10n/app_localizations.dart';
import '../commons/widgets/cuackdra/screen_app_bar.dart';
import '../commons/widgets/empty_state.dart';
import '../commons/widgets/error_state.dart';
import '../commons/widgets/skeleton.dart';
import 'riverpod/orders_provider.dart';
import 'section/widgets/order_card.dart';
import 'section/widgets/filter_tabs.dart';
import 'section/widgets/summary_banner.dart';

class OrdersContent extends ConsumerWidget {
  /// Desde la confirmación de compra el botón atrás vuelve al inicio.
  final OrdersOrigin origin;

  const OrdersContent({super.key, this.origin = OrdersOrigin.regular});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final allAsync = ref.watch(ordersAllProvider);
    final fromCheckout = origin == OrdersOrigin.fromCheckout;

    final scaffold = Scaffold(
      backgroundColor: AppColors.background,
      appBar: CuackdraAppBar(
        title: l10n.myOrders,
        subtitle: l10n.orderHistorySubtitle,
      ),
      body: allAsync.when(
        loading: () => const SkeletonList(itemCount: 4, itemHeight: 140),
        error: (_, error) => ErrorState(
          onRetry: () => ref.invalidate(ordersAllProvider),
          message: errorMessageFor(l10n, error),
        ),
        data: (allOrders) {
          final inTransit = allOrders
              .where((o) => o.status == 'in_transit')
              .length;
          final cuacks = allOrders.fold<int>(
            0,
            (sum, o) => sum + o.cuacksEarned,
          );
          final visible =
              ref.watch(ordersTabProvider).valueOrNull ??
              const <OrderListItemDomain>[];

          return CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: OrdersSummaryBanner(
                  total: allOrders.length,
                  inTransit: inTransit,
                  cuacks: cuacks,
                ),
              ),
              SliverToBoxAdapter(child: OrdersFilterTabs(all: allOrders)),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                  child: Text(
                    l10n.myOrders,
                    style: Theme.of(context).textTheme.headlineSmall
                        ?.copyWith(fontWeight: FontWeight.w800),
                  ),
                ),
              ),
              if (visible.isEmpty)
                SliverToBoxAdapter(
                  child: EmptyState(
                    icon: Icons.receipt_long_outlined,
                    title: l10n.noOrdersTitle,
                    subtitle: l10n.noOrdersSubtitle,
                  ),
                )
              else
                SliverPadding(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  sliver: SliverList.separated(
                    itemCount: visible.length,
                    itemBuilder: (context, index) => OrderCard(
                      order: visible[index],
                      onTap: () => context.push(
                        AppRoutes.orderDetail(visible[index].id),
                      ),
                    ),
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                  ),
                ),
              if (visible.isNotEmpty)
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 24),
                    child: Center(
                      child: Text(
                        l10n.ordersPageInfo(
                          1,
                          1,
                          visible.length,
                          allOrders.length,
                        ),
                        style: Theme.of(context).textTheme.labelSmall
                            ?.copyWith(color: AppColors.textMuted),
                      ),
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );

    return PopScope(
      canPop: !fromCheckout,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) context.go(AppRoutes.home);
      },
      child: scaffold,
    );
  }
}
