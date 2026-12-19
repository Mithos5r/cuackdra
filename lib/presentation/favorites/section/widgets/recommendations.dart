import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_tokens.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/format.dart';
import '../../../../domain/product.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../commons/providers/favorites_provider.dart';
import '../../../commons/widgets/cuackdra/favorite_button.dart';
import '../../../commons/widgets/cuackdra_image.dart';
import '../../../home/riverpod/home_provider.dart';

/// Sección "Amor patónico": recomendaciones basadas en lo guardado.
class Recommendations extends ConsumerWidget {
  final AppLocalizations l10n;

  const Recommendations({super.key, required this.l10n});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final homeAsync = ref.watch(homeContentProvider);
    if (homeAsync.isLoading && !homeAsync.hasValue) {
      return Padding(
        padding: const EdgeInsets.fromLTRB(16, 24, 16, 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.amorPatonico,
              style: Theme.of(context)
                  .textTheme
                  .titleLarge
                  ?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 12),
            const SizedBox(
              height: 180,
              child: Center(child: CircularProgressIndicator()),
            ),
          ],
        ),
      );
    }
    if (homeAsync.hasError && !homeAsync.hasValue) {
      return const SizedBox.shrink();
    }
    // Excluye los favoritos ya guardados para no repetirlos en la
    // recomendación.
    final favoriteIds = ref.watch(favoriteProductIdsProvider).valueOrNull;
    final home = homeAsync.valueOrNull;
    // La lista curada manda; si el panel todavía no la ha definido se
    // mantiene la recomendación basada en los más vendidos.
    final source = (home?.favoritos.isNotEmpty ?? false)
        ? home!.favoritos
        : home?.masVendidos ?? const <Product>[];
    final bestSellers = source
        .where((p) => !(favoriteIds?.contains(p.id) ?? false))
        .toList(growable: false);

    if (bestSellers.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 24, 16, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.amorPatonico,
                style: Theme.of(context).textTheme.titleLarge
                    ?.copyWith(fontWeight: FontWeight.w800),
              ),
              Text(
                l10n.inspiredByYou,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: AppColors.textMuted,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.2,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 240,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            itemCount: bestSellers.length,
            separatorBuilder: (_, _) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final product = bestSellers[index];
              return RecommendationCard(product: product);
            },
          ),
        ),
      ],
    );
  }
}

class RecommendationCard extends StatelessWidget {
  final Product product;

  const RecommendationCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.push(AppRoutes.product(product.id)),
      child: Container(
        width: 160,
        decoration: BoxDecoration(
          color: AppColors.surfaceContainerLowest,
          borderRadius: BorderRadius.circular(AppRadius.lg),
          border: Border.all(color: AppColors.warmBorder),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Container(
                margin: const EdgeInsets.all(AppSpacing.xs),
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainer,
                  borderRadius: BorderRadius.circular(AppRadius.md),
                ),
                clipBehavior: Clip.antiAlias,
                child: Stack(
                  children: [
                    Positioned.fill(child: CuackdraImage(product.imageUrl)),
                    Positioned(
                      right: 8,
                      top: 8,
                      child: FavoriteButton(productId: product.id),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.series,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: AppColors.textMuted,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    product.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.titleSmall
                        ?.copyWith(fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    formatPrice(product.price),
                    style: Theme.of(context).textTheme.titleSmall
                        ?.copyWith(fontWeight: FontWeight.w800),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
