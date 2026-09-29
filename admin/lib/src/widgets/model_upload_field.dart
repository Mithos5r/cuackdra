import 'package:file_selector/file_selector.dart';
import 'package:flutter/material.dart';

import '../converters/glb_to_fsceneb.dart';
import 'model_preview_dialog.dart';

/// Campo que permite elegir un `.glb`, convertirlo a `.fsceneb` en el navegador
/// y previsualizarlo, sin subir nada.
///
/// La conversión ocurre íntegramente en la memoria del navegador: el archivo no
/// se escribe en disco ni sale por la red hasta que el modelo se acepte y se
/// suba. Ese preview es el que permite descartar un `.glb` con la escala o los
/// materiales equivocados sin gastar una subida.
class ModelUploadField extends StatefulWidget {
  const ModelUploadField({super.key, this.onConverted});

  /// Recibe el modelo convertido cada vez que cambia, para que quien lo use
  /// pueda subirlo o descartar la conversión. `null` si no hay modelo listo.
  final ValueChanged<ConvertedModel?>? onConverted;

  @override
  State<ModelUploadField> createState() => _ModelUploadFieldState();
}

class _ModelUploadFieldState extends State<ModelUploadField> {
  ConvertedModel? _model;
  String? _fileName;
  bool _converting = false;

  Future<void> _pick() async {
    const typeGroup = XTypeGroup(
      label: 'Modelos 3D',
      extensions: ['glb'],
      mimeTypes: ['model/gltf-binary'],
    );
    final file = await openFile(acceptedTypeGroups: [typeGroup]);
    if (file == null) return;

    setState(() => _converting = true);
    try {
      final bytes = await file.readAsBytes();
      final converted = convertGlbToFsceneb(bytes);
      if (!mounted) return;
      setState(() {
        _model = converted;
        _fileName = file.name;
      });
      widget.onConverted?.call(converted);
    } on ModelConversionException catch (e) {
      if (!mounted) return;
      setState(() {
        _model = null;
        _fileName = null;
      });
      widget.onConverted?.call(null);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.message)));
    } finally {
      if (mounted) setState(() => _converting = false);
    }
  }

  void _clear() {
    setState(() {
      _model = null;
      _fileName = null;
    });
    widget.onConverted?.call(null);
  }

  Future<void> _preview() async {
    final model = _model;
    if (model == null) return;
    await showDialog<void>(
      context: context,
      builder: (_) => ModelPreviewDialog(model: model, title: _fileName),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final model = _model;
    final reason = model?.overLimitReason;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        OutlinedButton.icon(
          onPressed: _converting ? null : _pick,
          icon: _converting
              ? const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Icon(Icons.view_in_ar_outlined),
          label: Text(_converting ? 'Convirtiendo…' : 'Elegir archivo .glb'),
        ),
        if (model != null) ...[
          const SizedBox(height: 12),
          Text(
            '$_fileName · ${model.sourceSizeLabel} → ${model.sizeLabel}',
            style: textTheme.bodySmall,
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              FilledButton.tonalIcon(
                onPressed: _preview,
                icon: const Icon(Icons.play_circle_outline),
                label: const Text('Ver modelo'),
              ),
              const SizedBox(width: 8),
              TextButton.icon(
                onPressed: _clear,
                icon: const Icon(Icons.delete_outline),
                label: const Text('Quitar'),
              ),
            ],
          ),
          if (model.warnings.isNotEmpty) ...[
            const SizedBox(height: 8),
            Tooltip(
              message: model.warnings.join('\n'),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.warning_amber_rounded,
                    size: 16,
                    color: Colors.orange.shade800,
                  ),
                  const SizedBox(width: 6),
                  Flexible(
                    child: Text(
                      '${model.warnings.length} aviso(s) del importador',
                      style: textTheme.bodySmall?.copyWith(
                        color: Colors.orange.shade800,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
          if (reason != null) ...[
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.orange.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.orange.shade300),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.block,
                    size: 18,
                    color: Colors.orange.shade900,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      reason,
                      style: textTheme.bodySmall?.copyWith(
                        color: Colors.orange.shade900,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ] else if (!_converting) ...[
          const SizedBox(height: 8),
          Text(
            'Sin modelo 3D. Los productos que no lo tienen no muestran visor '
            'en la app.',
            style: textTheme.bodySmall,
          ),
        ],
      ],
    );
  }
}
