import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/router/app_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/format.dart';
import '../../l10n/app_localizations.dart';
import '../../presentation/profile/riverpod/profile_provider.dart';
import '../commons/widgets/cuackdra/screen_app_bar.dart';
import '../commons/widgets/empty_state.dart';
import '../commons/widgets/error_state.dart';
import 'riverpod/cart_provider.dart';
import 'section/widgets/cart_item_card.dart';
import 'section/widgets/checkout_bar.dart';
import 'section/widgets/free_shipping_banner.dart';
import 'section/widgets/order_summary.dart';
import 'section/widgets/trust_badges.dart';

class CartContent extends ConsumerWidget {
  const CartContent({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final cartAsync = ref.watch(cartViewProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CuackdraAppBar(
        title: l10n.myCart,
        subtitle: l10n.shoppingPond,
        actions: [
          if (cartAsync.valueOrNull case final cart? when cart.items.isNotEmpty)
            IconButton(
              onPressed: () => _confirmClear(context, ref, l10n),
              icon: const Icon(Icons.delete_sweep_outlined),
              tooltip: l10n.clearCart,
            ),
        ],
      ),
      body: cartAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, _) =>
            ErrorState(onRetry: () => ref.invalidate(cartViewProvider)),
        data: (cart) => cart.items.isEmpty
            ? Center(
                child: EmptyState(
                  icon: Icons.shopping_cart_outlined,
                  iconSize: 64,
                  title: l10n.cartEmpty,
                  subtitle: l10n.cartEmptySubtitle,
                  action: FilledButton(
                    onPressed: () => context.go(AppRoutes.search),
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.primaryContainer,
                      foregroundColor: AppColors.textPrimary,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 28,
                        vertical: 14,
                      ),
                    ),
                    child: Text(l10n.exploreLagoon),
                  ),
                ),
              )
            : ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  FreeShippingBanner(cart: cart),
                  const SizedBox(height: 16),
                  Text(
                    l10n.selectedArticles.toUpperCase(),
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      color: AppColors.textMuted,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1.2,
                    ),
                  ),
                  const SizedBox(height: 10),
                  ...cart.items.map(
                    (item) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: CartItemCard(item: item),
                    ),
                  ),
                  const SizedBox(height: 8),
                  CartOrderSummary(cart: cart),
                  const SizedBox(height: 16),
                  const TrustBadges(),
                  const SizedBox(height: 24),
                ],
              ),
      ),
      bottomNavigationBar: cartAsync.valueOrNull?.items.isNotEmpty ?? false
          ? CheckoutBar(
              total: formatCents(cartAsync.valueOrNull!.totalCents),
              isAuthenticated: ref.watch(isAuthenticatedProvider),
              onCheckout: () {
                final isAuth = ref.read(isAuthenticatedProvider);
                if (isAuth) {
                  context.push(AppRoutes.checkout);
                } else {
                  context.go(AppRoutes.profile);
                }
              },
            )
          : null,
    );
  }

  Future<void> _confirmClear(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.clearCart),
        content: Text(l10n.confirmClearCart),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(l10n.clearCart),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await clearCart(ref);
    }
  }
}
