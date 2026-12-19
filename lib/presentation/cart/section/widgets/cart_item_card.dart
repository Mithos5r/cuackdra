import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_tokens.dart';
import '../../../../core/errors/app_error.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/format.dart';
import '../../../../domain/cart_domain.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../commons/widgets/cuackdra_badge.dart';
import '../../../commons/widgets/cuackdra_image.dart';
import '../../../pdp/section/widgets/quantity_stepper.dart';
import '../../riverpod/cart_provider.dart';

class CartItemCard extends ConsumerStatefulWidget {
  final CartItemDomain item;

  const CartItemCard({super.key, required this.item});

  @override
  ConsumerState<CartItemCard> createState() => _CartItemCardState();
}

class _CartItemCardState extends ConsumerState<CartItemCard> {
  bool _busy = false;

  Future<void> _run(Future<void> Function() action, String errorPrefix) async {
    if (_busy) return;
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _busy = true);
    try {
      await action();
    } catch (e) {
      if (!mounted) return;
      messenger.showSnackBar(
        SnackBar(content: Text('$errorPrefix ${appErrorUserMessage(l10n, e)}')),
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final item = widget.item;
    final product = item.product;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(AppRadius.xl),
        border: Border.all(color: AppColors.warmBorder),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              Container(
                width: 96,
                height: 96,
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainer,
                  borderRadius: BorderRadius.circular(AppRadius.md),
                ),
                clipBehavior: Clip.antiAlias,
                child: CuackdraImage(product.imageUrl, fit: BoxFit.cover),
              ),
              Positioned(
                left: 6,
                top: 6,
                // Una serie larga no debe desbordar la miniatura (CODE-B-24).
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 84),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceContainerLowest,
                      borderRadius: BorderRadius.circular(AppRadius.pill),
                    ),
                    child: Text(
                      product.series,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        product.name,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.titleSmall
                            ?.copyWith(fontWeight: FontWeight.w800),
                      ),
                    ),
                    Semantics(
                      button: true,
                      label: l10n.removeItem,
                      child: InkWell(
                        onTap: _busy
                            ? null
                            : () => _run(
                                () => removeCartItem(ref, item.cartItemId),
                                l10n.errActionFailed,
                              ),
                        customBorder: const CircleBorder(),
                        child: Tooltip(
                          message: l10n.removeItem,
                          child: const SizedBox.square(
                            dimension: 44,
                            child: Icon(
                              Icons.close,
                              size: 20,
                              color: AppColors.textMuted,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  product.descriptionShort,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodySmall
                      ?.copyWith(color: AppColors.textMuted),
                ),
                const SizedBox(height: 6),
                CuackdraBadge(
                  label: l10n.cuacksPlus(product.cuackPoints),
                  icon: Icons.stars_outlined,
                  style: BadgeStyle.cuack,
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (product.originalPrice != null)
                            Text(
                              formatPrice(product.originalPrice!),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(context).textTheme.labelSmall
                                  ?.copyWith(
                                    color: AppColors.textMuted,
                                    decoration: TextDecoration.lineThrough,
                                  ),
                            ),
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
                    Opacity(
                      opacity: _busy ? 0.5 : 1,
                      child: IgnorePointer(
                        ignoring: _busy,
                        child: QuantityStepper(
                          value: item.quantity,
                          onChanged: (quantity) => _run(
                            () => updateCartItemQuantity(
                              ref,
                              item.cartItemId,
                              quantity,
                            ),
                            l10n.errActionFailed,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
