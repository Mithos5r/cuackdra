import 'package:cuackdra_viewer/cuackdra_viewer.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_tokens.dart';
import '../../../core/theme/app_colors.dart';
import '../../../domain/product.dart';
import '../../../l10n/app_localizations.dart';

/// Envoltura de la PDP: delega la escena en el visor compartido y aporta el
/// tema y los textos de la app.
///
/// Toda la lógica de la escena (carga, encuadre por bounds, gestos, rotación)
/// vive en `cuackdra_viewer`; aquí solo se decide cómo se ve y de qué origen
/// sale el modelo.
class Viewer3dSection extends StatefulWidget {
  const Viewer3dSection({super.key, required this.model, this.autoRotate});

  /// De dónde sale el modelo. La PDP solo abre este widget cuando el pato
  /// tiene uno, así que no hace falta un valor por defecto que tape el error si
  /// algún día se abre sin modelo.
  final ModelSource model;

  /// Si el modelo gira solo. `null` se trata como `false`.
  final bool? autoRotate;

  @override
  State<Viewer3dSection> createState() => _Viewer3dSectionState();
}

class _Viewer3dSectionState extends State<Viewer3dSection> {
  late SceneLoader _loader;

  Key _getLoaderKey(ModelSource model) {
    return switch (model) {
      UrlModelSource(:final url) => ValueKey('url:$url'),
      AssetModelSource(:final assetPath) => ValueKey('asset:$assetPath'),
    };
  }

  SceneLoader _createLoader(ModelSource model) {
    return switch (model) {
      // El cacheado es el loader de producción: los modelos llegan a 4 MB y
      // el usuario va y vuelve entre PDPs. El de asset no lo necesita, el
      // bundle ya lo resuelve Flutter.
      UrlModelSource(:final url) => CachedUrlSceneLoader(url),
      AssetModelSource(:final assetPath) => AssetSceneLoader(assetPath),
    };
  }

  @override
  void initState() {
    super.initState();
    _loader = _createLoader(widget.model);
  }

  @override
  void didUpdateWidget(covariant Viewer3dSection oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.model.runtimeType != widget.model.runtimeType) {
      _loader = _createLoader(widget.model);
      return;
    }
    switch ((oldWidget.model, widget.model)) {
      case (final UrlModelSource o, final UrlModelSource n):
        if (o.url != n.url) {
          _loader = _createLoader(widget.model);
        }
        break;
      case (final AssetModelSource o, final AssetModelSource n):
        if (o.assetPath != n.assetPath) {
          _loader = _createLoader(widget.model);
        }
        break;
      default:
        _loader = _createLoader(widget.model);
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return SceneViewer(
      key: _getLoaderKey(widget.model),
      loader: _loader,
      autoRotate: widget.autoRotate ?? false,
      margin: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
      backgroundColors: const [AppColors.skyLight, AppColors.skyBlue],
      foregroundColor: AppColors.textPrimary,
      hintText: l10n.viewerHint,
      unavailableText: l10n.viewerUnavailable,
      pauseLabel: l10n.viewerPause,
      playLabel: l10n.viewerPlay,
      resetLabel: l10n.viewerReset,
    );
  }
}
