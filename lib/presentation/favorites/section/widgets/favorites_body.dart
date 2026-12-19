import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_tokens.dart';
import '../../../../core/router/app_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../domain/product.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../commons/widgets/error_state.dart';
import '../../../commons/widgets/skeleton.dart';
import '../../riverpod/favorites_provider.dart';
import '../../../commons/widgets/empty_state.dart';
import 'favorite_card.dart';
import 'filter_chips.dart';
import 'nest_banner.dart';
import 'recommendations.dart';

class FavoritesBody extends ConsumerWidget {
  final AsyncValue<List<Product>> productsAsync;
  final List<Product> products;

  const FavoritesBody({
    super.key,
    required this.productsAsync,
    required this.products,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);

    if (productsAsync.isLoading && !productsAsync.hasValue) {
      return const SkeletonGrid();
    }
    if (productsAsync.hasError && !productsAsync.hasValue) {
      return ErrorState(
        onRetry: () => ref.invalidate(favoriteProductsProvider),
      );
    }

    final filtered = filterFavorites(
      products,
      ref.watch(favoritesFilterProvider),
    );

    return CustomScrollView(
      slivers: [
        if (products.isNotEmpty)
          SliverToBoxAdapter(child: NestBanner(products: products)),
        if (products.isNotEmpty)
          SliverToBoxAdapter(child: FavoritesFilterChips(products: products)),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppColors.surfaceContainer,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.info_outline,
                    size: 16,
                    color: AppColors.onSurfaceVariant,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      l10n.stockDisclaimer,
                      style: Theme.of(context).textTheme.labelSmall
                          ?.copyWith(color: AppColors.onSurfaceVariant),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        if (filtered.isEmpty)
          SliverToBoxAdapter(
            child: EmptyState(
              icon: Icons.favorite_border,
              title: l10n.noFavoritesTitle,
              subtitle: l10n.noFavoritesSubtitle,
              action: FilledButton.icon(
                onPressed: () => GoRouter.of(context).go(AppRoutes.search),
                icon: const Icon(Icons.search),
                label: Text(l10n.discoverDucks),
              ),
            ),
          )
        else
          SliverPadding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 0.72,
              ),
              delegate: SliverChildBuilderDelegate(
                (context, index) => FavoriteCard(product: filtered[index]),
                childCount: filtered.length,
              ),
            ),
          ),
        SliverToBoxAdapter(child: Recommendations(l10n: l10n)),
        const SliverToBoxAdapter(child: SizedBox(height: 24)),
      ],
    );
  }
}
