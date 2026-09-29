import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/app_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../l10n/app_localizations.dart';
import '../../cart/riverpod/cart_provider.dart';
import '../../commons/widgets/cuackdra/patobot_bubble.dart';
import '../riverpod/profile_provider.dart';
import 'widgets/nav_tile.dart';

class UnauthenticatedSection extends ConsumerWidget {
  const UnauthenticatedSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final domain = ref.watch(profileContentProvider);

    return domain.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (_, _) => Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.cloud_off, color: AppColors.textMuted, size: 48),
              const SizedBox(height: 12),
              Text(l10n.errorLoadingContent, textAlign: TextAlign.center),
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
      data: (content) => ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const SizedBox(height: 8),
          Container(
            width: 84,
            height: 84,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.primaryContainer,
            ),
            child: const Icon(
              Icons.emoji_nature,
              size: 48,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 12),
          Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.secondaryContainer,
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                l10n.clubCuackBadge,
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: AppColors.onSecondaryContainer,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Center(
            child: Text(
              l10n.keepYourPond,
              style: Theme.of(context).textTheme.headlineMedium
                  ?.copyWith(fontWeight: FontWeight.w800),
            ),
          ),
          const SizedBox(height: 6),
          Center(
            child: Text(
              l10n.syncText,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium
                  ?.copyWith(color: AppColors.textMuted),
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () => context.push(AppRoutes.auth),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
            child: Text(l10n.loginRegister),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () => signInAsGuest(ref),
              icon: const Icon(Icons.emoji_nature_outlined, size: 22),
              label: Text(l10n.continueAsGuest),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Center(
            child: TextButton(
              onPressed: () => context.push(AppRoutes.resetPassword),
              child: Text(l10n.forgotPassword),
            ),
          ),
          const SizedBox(height: 24),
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
          const SizedBox(height: 12),
          const PatobotBubble(compact: true),
          const SizedBox(height: 24),
          Center(
            child: Text(
              l10n.footerVersion,
              style: Theme.of(context).textTheme.labelSmall
                  ?.copyWith(color: AppColors.textMuted),
            ),
          ),
          const SizedBox(height: 120),
        ],
      ),
    );
  }
}
