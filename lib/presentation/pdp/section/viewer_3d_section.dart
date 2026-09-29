import 'package:cuackdra_viewer/cuackdra_viewer.dart';
import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../l10n/app_localizations.dart';

/// Envoltura de la PDP: delega la escena en el visor compartido y aporta el
/// tema y los textos de la app.
///
/// Toda la lógica de la escena (carga, encuadre por bounds, gestos, rotación)
/// vive en `cuackdra_viewer`; aquí solo se decide cómo se ve.
class Viewer3dSection extends StatelessWidget {
  const Viewer3dSection({super.key, this.assetPath = 'assets/models/flutter_duck.glb'});

  /// Asset empaquetado que se usa cuando el producto no tiene modelo servido.
  /// En modo mock el storefront lo pasa siempre; con el backend activo se
  /// cambia por la URL del `.fsceneb` que devuelve la API.
  final String assetPath;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return SceneViewer(
      loader: AssetSceneLoader(assetPath),
      margin: const EdgeInsets.symmetric(horizontal: 16),
      backgroundColors: const [AppColors.skyLight, AppColors.skyBlue],
      foregroundColor: AppColors.textPrimary,
      hintText: l10n.viewerHint,
      unavailableText: l10n.viewerUnavailable,
    );
  }
}
