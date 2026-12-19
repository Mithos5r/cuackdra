import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/app_tokens.dart';
import '../../core/errors/app_error.dart';
import '../../core/router/app_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/format.dart';
import '../../l10n/app_localizations.dart';
import '../../presentation/profile/riverpod/profile_provider.dart';
import '../commons/widgets/cuackdra/screen_app_bar.dart';
import '../commons/widgets/empty_state.dart';
import '../commons/widgets/error_state.dart';
import '../commons/widgets/skeleton.dart';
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
        loading: () => const SkeletonList(itemCount: 3, itemHeight: 132),
        error: (_, error) => ErrorState(
          onRetry: () => ref.invalidate(cartViewProvider),
          message: errorMessageFor(l10n, error),
        ),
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
            : ListView.builder(
                padding: const EdgeInsets.all(AppSpacing.lg),
                itemCount: cart.items.length + 5,
                itemBuilder: (context, index) {
                  if (index == 0) return FreeShippingBanner(cart: cart);
                  if (index == 1) return const SizedBox(height: 16);
                  if (index == 2) {
                    return Text(
                      l10n.selectedArticles.toUpperCase(),
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        color: AppColors.textMuted,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.2,
                      ),
                    );
                  }
                  if (index == 3) return const SizedBox(height: 10);
                  final itemIndex = index - 4;
                  if (itemIndex < cart.items.length) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: CartItemCard(item: cart.items[itemIndex]),
                    );
                  }
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(height: 8),
                      CartOrderSummary(cart: cart),
                      const SizedBox(height: 16),
                      const TrustBadges(),
                      const SizedBox(height: 24),
                    ],
                  );
                },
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
    if (confirmed != true || !context.mounted) return;
    final messenger = ScaffoldMessenger.of(context);
    try {
      await clearCart(ref);
    } catch (e) {
      messenger.showSnackBar(
        SnackBar(content: Text(appErrorUserMessage(l10n, e))),
      );
    }
  }
}
