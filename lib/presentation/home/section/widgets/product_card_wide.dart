import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_tokens.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/utils/format.dart';
import '../../../../domain/product.dart';
import '../../../commons/widgets/color_tint.dart';
import '../../../commons/widgets/cuackdra/favorite_button.dart';
import '../../../commons/widgets/cuackdra_image.dart';
import '../../../commons/widgets/rating_row.dart';

class ProductCardWide extends StatelessWidget {
  final Product product;
  final int? rank;
  final double width;

  const ProductCardWide({
    super.key,
    required this.product,
    this.rank,
    this.width = 220,
  });

  @override
  Widget build(BuildContext context) {
    final tint = ProductTint.parse(product.tintColorHex);

    return Semantics(
      button: true,
      label: product.name,
      child: GestureDetector(
        onTap: () => context.push(AppRoutes.product(product.id)),
      child: Container(
        width: width,
        decoration: BoxDecoration(
          color: AppColors.surfaceContainerLowest,
          borderRadius: BorderRadius.circular(AppRadius.xl),
          border: Border.all(color: AppColors.warmBorder),
          boxShadow: AppTheme.cardShadow,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Container(
                  width: 90,
                  height: 148,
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
                if (rank != null)
                  Positioned(
                    top: 8,
                    left: 8,
                    child: Container(
                      width: 24,
                      height: 24,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: AppColors.textPrimary,
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        '#$rank',
                        style: Theme.of(context).textTheme.labelSmall
                            ?.copyWith(color: Colors.white),
                      ),
                    ),
                  ),
              ],
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 12,
                ),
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
                          ?.copyWith(fontWeight: FontWeight.w700),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    RatingRow(
                      rating: product.rating,
                      reviewCount: product.reviewCount,
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            formatPrice(product.price),
                            style: Theme.of(context).textTheme.titleMedium
                                ?.copyWith(fontWeight: FontWeight.w800),
                          ),
                        ),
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
    );
  }
}
