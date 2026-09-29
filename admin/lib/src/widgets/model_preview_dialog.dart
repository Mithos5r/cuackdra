import 'package:cuackdra_viewer/cuackdra_viewer.dart';
import 'package:flutter/material.dart';

import '../converters/glb_to_fsceneb.dart';

/// Previsualiza un modelo ya convertido, sin subirlo.
///
/// Los bytes van directos a [BytesSceneLoader]: ni disco ni red. Es la misma
/// escena que verá el usuario en la app, con el mismo encuadre automático, así
/// que lo que se ve aquí es lo que se guardará.
class ModelPreviewDialog extends StatelessWidget {
  const ModelPreviewDialog({super.key, required this.model, this.title});

  /// Modelo convertido a `.fsceneb`.
  final ConvertedModel model;

  /// Nombre del archivo de origen, para el título del diálogo.
  final String? title;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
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
                  'Así se verá en la app. Mantén pulsado para girar a mano.',
                  style: textTheme.bodySmall,
                ),
              ),
              SceneViewer(
                loader: BytesSceneLoader(model.bytes),
                unavailableText:
                    'No se ha podido mostrar este modelo en el navegador.',
                hintText: 'Arrastra manteniendo pulsado',
                height: 320,
              ),
              Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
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
