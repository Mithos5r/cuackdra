import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_tokens.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/format.dart';
import '../../../domain/pdp_domain.dart';
import '../../../l10n/app_localizations.dart';
import '../../commons/widgets/cuackdra/favorite_button.dart';
import '../../commons/widgets/cuackdra_badge.dart';
import '../../commons/widgets/rating_row.dart';
import '../riverpod/pdp_provider.dart';
import 'widgets/detail_tabs.dart';
import 'widgets/quantity_stepper.dart';

class ProductInfoSection extends ConsumerWidget {
  final PdpContentDomain domain;

  const ProductInfoSection({super.key, required this.domain});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final product = domain.product;
    final quantity = ref.watch(pdpQuantityProvider(product.id));

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(AppSpacing.lg),
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerLowest,
              borderRadius: BorderRadius.circular(AppRadius.xl),
              border: Border.all(color: AppColors.warmBorder),
              boxShadow: AppTheme.cardShadow,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: RatingRow(
                        rating: product.rating,
                        reviewCount: product.reviewCount,
                        size: 18,
                      ),
                    ),
                    FavoriteButton(productId: product.id),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  product.name,
                  style: Theme.of(context).textTheme.headlineSmall
                      ?.copyWith(fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 4),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      formatPrice(product.price),
                      style: Theme.of(context).textTheme.headlineMedium
                          ?.copyWith(fontWeight: FontWeight.w800),
                    ),
                    if (product.originalPrice != null) ...[
                      const SizedBox(width: 8),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 2),
                        child: Text(
                          formatPrice(product.originalPrice!),
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(
                                decoration: TextDecoration.lineThrough,
                                color: AppColors.textMuted,
                              ),
                        ),
                      ),
                    ],
                    const Spacer(),
                    CuackdraBadge(
                      label: l10n.productPoints(product.cuackPoints),
                      style: BadgeStyle.cuack,
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Text(
                      l10n.quantity,
                      style: Theme.of(context).textTheme.bodyMedium
                          ?.copyWith(fontWeight: FontWeight.w600),
                    ),
                    const Spacer(),
                    QuantityStepper(
                      value: quantity,
                      onChanged: (v) =>
                          ref
                                  .read(
                                    pdpQuantityProvider(product.id).notifier,
                                  )
                                  .state =
                              v,
                    ),
                  ],
                ),
              ],
            ),
          ),
          if (domain.features.isNotEmpty) ...[
            const SizedBox(height: 16),
            SizedBox(
              height: 44,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: domain.features.length,
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final f = domain.features[index];
                  return _FeaturePill(feature: f);
                },
              ),
            ),
          ],
          const SizedBox(height: 20),
          DetailTabs(domain: domain),
          const SizedBox(height: 16),
          _ReviewTeaser(domain: domain),
          const SizedBox(height: 100),
        ],
      ),
    );
  }
}

class _FeaturePill extends StatelessWidget {
  final ProductFeature feature;
  const _FeaturePill({required this.feature});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppRadius.pill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(_iconFor(feature.icon), size: 16, color: AppColors.secondary),
          const SizedBox(width: 6),
          Text(
            feature.label,
            style: Theme.of(context).textTheme.labelMedium
                ?.copyWith(fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }

  IconData _iconFor(String icon) {
    return switch (icon) {
      'verified' => Icons.verified_outlined,
      'shield' => Icons.shield_outlined,
      'spa' => Icons.spa_outlined,
      'volume_up' => Icons.volume_up_outlined,
      _ => Icons.check_circle_outline,
    };
  }
}

class _ReviewTeaser extends StatelessWidget {
  final PdpContentDomain domain;
  const _ReviewTeaser({required this.domain});

  @override
  Widget build(BuildContext context) {
    final review = domain.reviews.firstOrNull;
    if (review == null) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context);
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.format_quote, color: AppColors.secondary),
              const SizedBox(width: 8),
              Text(
                l10n.communityReview,
                style: Theme.of(context).textTheme.labelMedium
                    ?.copyWith(fontWeight: FontWeight.w800),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            l10n.reviewQuote(review.comment),
            style: Theme.of(context).textTheme.bodyMedium
                ?.copyWith(fontStyle: FontStyle.italic),
          ),
          const SizedBox(height: 4),
          Text(
            l10n.reviewAuthor(review.author),
            style: Theme.of(context).textTheme.labelSmall
                ?.copyWith(color: AppColors.textMuted),
          ),
        ],
      ),
    );
  }
}
