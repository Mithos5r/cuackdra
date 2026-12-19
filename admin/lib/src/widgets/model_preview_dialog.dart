import 'package:cuackdra_viewer/cuackdra_viewer.dart';
import 'package:material_ui/material_ui.dart';

import '../converters/glb_to_fsceneb.dart';

/// Previsualiza un modelo ya convertido, sin subirlo.
///
/// Los bytes van directos a [BytesSceneLoader]: ni disco ni red. Es la misma
/// escena que verá el usuario en la app, con el mismo encuadre automático, así
/// que lo que se ve aquí es lo que se guardará.
class ModelPreviewDialog extends StatelessWidget {
  const ModelPreviewDialog({super.key, required this.model, this.title})
    : _servedUrl = null;

  /// Previsualiza el modelo que el servidor ya está sirviendo, por HTTP.
  ///
  /// Es la comprobación de que la ruta `/models/**` y los bytes guardados
  /// funcionan de verdad, no solo de que la conversión local va bien.
  const ModelPreviewDialog.served({
    super.key,
    required String url,
    this.title,
  }) : model = null,
       _servedUrl = url;

  /// Modelo convertido a `.fsceneb`, aún sin subir. `null` en el preview servido.
  final ConvertedModel? model;

  /// URL absoluta del modelo servido. `null` en el preview local.
  final String? _servedUrl;

  /// Nombre del archivo de origen, para el título del diálogo.
  final String? title;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final model = this.model;
    final servedUrl = _servedUrl;
    return Dialog(
      insetPadding: const EdgeInsets.all(24),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 640),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 24, 16, 0),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        title ?? 'Vista previa',
                        style: textTheme.titleMedium,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(Icons.close),
                      tooltip: 'Cerrar',
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 0, 24, 8),
                child: Text(
                  servedUrl != null
                      ? 'Cargado desde el servidor, como lo verá el usuario. '
                            'Mantén pulsado para girar a mano.'
                      : 'Así se verá en la app. Mantén pulsado para girar a mano.',
                  style: textTheme.bodySmall,
                ),
              ),
              SceneViewer(
                loader: modelPreviewLoader(model: model, servedUrl: servedUrl),
                unavailableText:
                    'No se ha podido mostrar este modelo en el navegador.',
                hintText: 'Arrastra manteniendo pulsado',
                pauseLabel: 'Pausar rotación',
                playLabel: 'Reanudar rotación',
                resetLabel: 'Restablecer vista',
                height: 320,
              ),
              Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (model != null) ...[
                      Text(
                        '${model.sourceSizeLabel} → ${model.sizeLabel}',
                        style: textTheme.bodyMedium,
                      ),
                      if (model.exceedsLimit) ...[
                        const SizedBox(height: 8),
                        Text(
                          model.overLimitReason!,
                          style: textTheme.bodySmall?.copyWith(
                            color: Colors.orange.shade900,
                          ),
                        ),
                      ],
                      if (model.warnings.isNotEmpty) ...[
                        const SizedBox(height: 8),
                        Text(
                          'Avisos del importador:\n${model.warnings.join('\n')}',
                          style: textTheme.bodySmall,
                        ),
                      ],
                    ] else if (servedUrl != null)
                      Text(servedUrl, style: textTheme.bodySmall),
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

/// Elige de dónde carga el modelo del preview.
///
/// Con [servedUrl] se ve lo que el servidor está sirviendo de verdad, que es lo
/// único que comprueba que la ruta `/models/**` funciona. Sin ella se ven los
/// bytes locales, sin red.
///
/// Se extrae aparte del `build` porque [SceneViewer] necesita GPU y un test de
/// widget no puede montarlo, pero la elección de qué se carga sí importa.
SceneLoader modelPreviewLoader({ConvertedModel? model, String? servedUrl}) {
  if (servedUrl != null) return UrlSceneLoader(servedUrl);
  return BytesSceneLoader(model!.bytes);
}
