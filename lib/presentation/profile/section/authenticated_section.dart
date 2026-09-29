import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/app_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../l10n/app_localizations.dart';
import '../../cart/riverpod/cart_provider.dart';
import '../../commons/providers/favorites_provider.dart';
import '../../commons/widgets/cuackdra/patobot_bubble.dart';
import '../../commons/widgets/error_state.dart';
import '../../commons/widgets/snackbars.dart';
import '../riverpod/profile_provider.dart';
import 'widgets/loyalty_card.dart';
import 'widgets/nav_tile.dart';
import 'widgets/order_tracker.dart';
import 'widgets/profile_header.dart';

class AuthenticatedSection extends ConsumerWidget {
  const AuthenticatedSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final domain = ref.watch(profileContentProvider);

    return domain.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (_, error) => Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.cloud_off, color: AppColors.textMuted, size: 48),
              const SizedBox(height: 12),
              Text(errorMessageFor(l10n, error), textAlign: TextAlign.center),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: () => ref.invalidate(profileContentProvider),
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.primaryContainer,
                  foregroundColor: AppColors.textPrimary,
                ),
                icon: const Icon(Icons.refresh),
                label: Text(l10n.retry),
              ),
            ],
          ),
        ),
      ),
      data: (content) {
        final user = content.user;
        final orders = content.orders;
        final inTransit = orders.where((o) => o.inTransit).length;

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            ProfileHeader(user: user),
            const SizedBox(height: 16),
            LoyaltyCard(loyalty: content.loyalty),
            const SizedBox(height: 16),
            _SectionTitle(l10n.myAccount),
            const SizedBox(height: 10),
            NavTile(
              icon: Icons.badge_outlined,
              title: l10n.profileData,
              trailing: user.email,
              iconBackground: AppColors.primaryContainer,
              iconColor: AppColors.onPrimaryContainer,
              onTap: () => context.push(AppRoutes.profileData),
            ),
            const SizedBox(height: 10),
            NavTile(
              icon: Icons.receipt_long_outlined,
              title: l10n.myOrders,
              trailing: l10n.ordersSummary(orders.length, inTransit),
              iconBackground: AppColors.mintContainer,
              iconColor: AppColors.mintText,
              onTap: () => context.push(AppRoutes.orders),
            ),
            const SizedBox(height: 10),
            NavTile(
              icon: Icons.shopping_cart_outlined,
              title: l10n.myCart,
              trailing: l10n.cartItems(
                ref.watch(cartViewProvider).valueOrNull?.itemCount ??
                    content.cartItems,
              ),
              iconBackground: AppColors.secondaryContainer,
              iconColor: AppColors.onSecondaryContainer,
              onTap: () => context.push(AppRoutes.cart),
            ),
            const SizedBox(height: 10),
            NavTile(
              icon: Icons.workspace_premium_outlined,
              title: l10n.myCuacks,
              trailing: '${user.cuacksClub} ${l10n.cuackPoints}',
              iconBackground: AppColors.cuackYellow,
              iconColor: AppColors.cuackYellowText,
              onTap: () => showComingSoon(context),
            ),
            const SizedBox(height: 10),
            NavTile(
              icon: Icons.favorite_border,
              title: l10n.favoriteDucks,
              trailing: l10n.favoriteCount(
                ref.watch(favoriteProductIdsProvider).valueOrNull?.length ??
                    content.wishlistCount,
              ),
              iconBackground: AppColors.babyPink,
              iconColor: AppColors.tertiary,
              onTap: () => context.push(AppRoutes.favorites),
            ),
            const SizedBox(height: 10),
            NavTile(
              icon: Icons.settings_outlined,
              title: l10n.settings,
              iconBackground: AppColors.surfaceContainerHighest,
              iconColor: AppColors.textPrimary,
              onTap: () => showComingSoon(context),
            ),
            const SizedBox(height: 16),
            _SectionTitle(l10n.activeOrder),
            const SizedBox(height: 10),
            if (inTransit > 0)
              OrderTracker(order: orders.firstWhere((o) => o.inTransit)),
            const SizedBox(height: 16),
            const PatobotBubble(),
            const SizedBox(height: 16),
            OutlinedButton.icon(
              onPressed: () => signOut(ref),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.error,
                side: const BorderSide(color: AppColors.errorContainer),
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              icon: const Icon(Icons.logout),
              label: Text(l10n.logout),
            ),
            const SizedBox(height: 12),
            Center(
              child: Text(
                l10n.footerVersion,
                style: Theme.of(context).textTheme.labelSmall
                    ?.copyWith(color: AppColors.textMuted),
              ),
            ),
            const SizedBox(height: 120),
          ],
        );
      },
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  const _SectionTitle(this.title);

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: Theme.of(context).textTheme.headlineSmall
          ?.copyWith(fontWeight: FontWeight.w800),
    );
  }
}
