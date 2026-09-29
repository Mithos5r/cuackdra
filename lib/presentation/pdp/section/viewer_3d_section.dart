import 'package:cuackdra_viewer/cuackdra_viewer.dart';
import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../domain/product.dart';
import '../../../l10n/app_localizations.dart';

/// Envoltura de la PDP: delega la escena en el visor compartido y aporta el
/// tema y los textos de la app.
///
/// Toda la lógica de la escena (carga, encuadre por bounds, gestos, rotación)
/// vive en `cuackdra_viewer`; aquí solo se decide cómo se ve y de qué origen
/// sale el modelo.
class Viewer3dSection extends StatelessWidget {
  const Viewer3dSection({super.key, required this.model, this.autoRotate});

  /// De dónde sale el modelo. La PDP solo abre este widget cuando el pato
  /// tiene uno, así que no hace falta un valor por defecto que tape el error si
  /// algún día se abre sin modelo.
  final ModelSource model;

  /// Si el modelo gira solo. `null` se trata como `false`.
  final bool? autoRotate;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return SceneViewer(
      loader: switch (model) {
        // El cacheado es el loader de producción: los modelos llegan a 4 MB y
        // el usuario va y vuelve entre PDPs. El de asset no lo necesita, el
        // bundle ya lo resuelve Flutter.
        UrlModelSource(:final url) => CachedUrlSceneLoader(url),
        AssetModelSource(:final assetPath) => AssetSceneLoader(assetPath),
      },
      autoRotate: autoRotate ?? false,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      backgroundColors: const [AppColors.skyLight, AppColors.skyBlue],
      foregroundColor: AppColors.textPrimary,
      hintText: l10n.viewerHint,
      unavailableText: l10n.viewerUnavailable,
    );
  }
}
