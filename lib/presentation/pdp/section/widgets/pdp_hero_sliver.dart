import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_tokens.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../domain/pdp_domain.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../commons/widgets/color_tint.dart';
import '../../../commons/widgets/cuackdra_image.dart';

/// Hero sliver del PDP: imagen del patito, badges y CTA del visor 3D.
class PdpHeroSliver extends ConsumerWidget {
  final PdpContentDomain domain;
  final VoidCallback onOpenViewer;

  const PdpHeroSliver({
    super.key,
    required this.domain,
    required this.onOpenViewer,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final product = domain.product;
    final hasModel = product.model != null;

    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
        // El hero entero es el botón del visor. Sin modelo no hay a dónde ir,
        // así que se queda en una imagen y no captura el tap: un gesto que no
        // hace nada se siente como una app rota.
        child: Semantics(
          button: hasModel,
          label: hasModel ? l10n.viewer360Label : product.name,
          child: GestureDetector(
            onTap: hasModel ? onOpenViewer : null,
          child: Container(
            height: 320,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(28),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  ProductTint.parse(product.tintColorHex),
                  ProductTint.parse(product.tintColorHex)
                      .withValues(alpha: 0.6),
                ],
              ),
            ),
            clipBehavior: Clip.antiAlias,
            child: Stack(
              children: [
                Center(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.xl),
                    child: CuackdraImage(product.imageUrl, fit: BoxFit.contain),
                  ),
                ),
                // Sin modelo no se ofrece 3D: prometer un visor que no existe
                // es peor que no ofrecerlo.
                if (hasModel)
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: Container(
                      margin: const EdgeInsets.all(AppSpacing.lg),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.textPrimary,
                        borderRadius: BorderRadius.circular(AppRadius.pill),
                        boxShadow: AppTheme.elevatedShadow,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.threed_rotation,
                            color: Colors.white,
                            size: 18,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            l10n.viewer360Label,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                Align(
                  alignment: Alignment.topLeft,
                  child: Container(
                    margin: const EdgeInsets.all(AppSpacing.lg),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.babyPink,
                      borderRadius: BorderRadius.circular(AppRadius.pill),
                    ),
                    child: Text(
                      l10n.editionLimited,
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: AppColors.tertiary,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ),
                if (product.serialNumber?.toString() case final serialNumber?
                    when serialNumber.isNotEmpty)
                  Align(
                    alignment: Alignment.topRight,
                    child: Container(
                      margin: const EdgeInsets.all(AppSpacing.lg),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.5),
                        borderRadius: BorderRadius.circular(AppRadius.pill),
                      ),
                      child: Text(
                        l10n.serialBadge(
                          serialNumber.padLeft(3, '0'),
                          product.totalEdition ?? 0,
                        ),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
      ),
    );
  }
}