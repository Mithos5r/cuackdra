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

class ProductCardCompact extends StatelessWidget {
  final Product product;
  final double width;

  const ProductCardCompact({
    super.key,
    required this.product,
    this.width = 160,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Container(
                  width: width,
                  height: 140,
                  decoration: BoxDecoration(
                    color: tint,
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(24),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    child: CuackdraImage(product.imageUrl, fit: BoxFit.contain),
                  ),
                ),
                if (product.badges.isNotEmpty)
                  Positioned(
                    top: 8,
                    left: 8,
                    child: CuackdraBadge(label: product.badges.first),
                  ),
                Positioned(
                  top: 6,
                  right: 6,
                  child: FavoriteButton(productId: product.id),
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 8,
                  child: Center(
                    child: CuackdraBadge(
                      label: l10n.productPoints(product.cuackPoints),
                      style: BadgeStyle.cuack,
                    ),
                  ),
                ),
              ],
            ),
            Padding(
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
                        ?.copyWith(fontWeight: FontWeight.w700),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 6),
                  RatingRow(rating: product.rating, size: 14),
                  const SizedBox(height: 8),
                  Text(
                    formatPrice(product.price),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.titleMedium
                        ?.copyWith(fontWeight: FontWeight.w800),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      ),
    );
  }
}
