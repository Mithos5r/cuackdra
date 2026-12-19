import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_tokens.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/utils/format.dart';
import '../../../../domain/product.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../commons/widgets/color_tint.dart';
import '../../../commons/widgets/cuackdra/favorite_button.dart';
import '../../../commons/widgets/cuackdra_image.dart';
import '../../../commons/widgets/cuackdra_badge.dart';
import '../../../commons/widgets/rating_row.dart';

class SearchResultCard extends StatelessWidget {
  final Product product;

  const SearchResultCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final product = this.product;
    final tint = ProductTint.parse(product.tintColorHex);

    return Semantics(
      button: true,
      label: product.name,
      child: GestureDetector(
        onTap: () => context.push(AppRoutes.product(product.id)),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surfaceContainerLowest,
          borderRadius: BorderRadius.circular(AppRadius.xl),
          border: Border.all(color: AppColors.warmBorder),
          boxShadow: AppTheme.cardShadow,
        ),
        child: SizedBox(
          height: 152,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              DecoratedBox(
                decoration: BoxDecoration(
                  color: tint,
                  borderRadius: const BorderRadius.horizontal(
                    left: Radius.circular(24),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.sm),
                  child: CuackdraImage(product.imageUrl, fit: BoxFit.contain),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        product.series,
                        style: Theme.of(context).textTheme.labelSmall
                            ?.copyWith(color: AppColors.textMuted),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        product.name,
                        style: Theme.of(context).textTheme.bodyMedium
                            ?.copyWith(fontWeight: FontWeight.w800),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      RatingRow(rating: product.rating),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          Text(
                            formatPrice(product.price),
                            style: Theme.of(context).textTheme.titleMedium
                                ?.copyWith(fontWeight: FontWeight.w800),
                          ),
                          if (product.originalPrice != null) ...[
                            const SizedBox(width: 6),
                            Text(
                              formatPrice(product.originalPrice!),
                              style: Theme.of(context).textTheme.bodySmall
                                  ?.copyWith(
                                    decoration: TextDecoration.lineThrough,
                                    color: AppColors.textMuted,
                                  ),
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          CuackdraBadge(
                            label: l10n.productPoints(product.cuackPoints),
                            style: BadgeStyle.cuack,
                          ),
                          const Spacer(),
                          FavoriteButton(productId: product.id),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      ),
    );
  }
}