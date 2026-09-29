import 'dart:typed_data';

import 'package:cuackdra_client/cuackdra_client.dart' as cuackdra;
import 'package:file_selector/file_selector.dart';
import 'package:flutter/material.dart';

import '../converters/glb_to_fsceneb.dart';
import '../util/assets.dart';
import 'model_preview_dialog.dart';

/// Campo que permite elegir un `.glb`, convertirlo a `.fsceneb` en el navegador,
/// previsualizarlo y subirlo.
///
/// La conversión ocurre íntegramente en la memoria del navegador: el archivo no
/// se escribe en disco ni sale por la red hasta que se pulsa Subir. Ese preview
/// es el que permite descartar un `.glb` con la escala o los materiales
/// equivocados sin gastar una subida.
///
/// Cuando el producto ya tiene un modelo servido ([initialUrl]), se ofrece
/// previsualizar **ese**, que es lo que verá el usuario en la app, y no solo el
/// recién convertido.
class ModelUploadField extends StatefulWidget {
  const ModelUploadField({
    super.key,
    required this.client,
    required this.productId,
    required this.onUploaded,
    this.initialUrl,
    this.initialBytes,
  });

  final cuackdra.Client client;

  /// Producto al que se asocia el modelo. El endpoint lo necesita para poder
  /// borrar el modelo anterior al sustituirlo.
  final int productId;

  /// Ruta o URL del modelo ya subido, tal y como la devuelve la API.
  final String? initialUrl;

  /// Tamaño en bytes del modelo ya subido, para mostrarlo junto al nuevo.
  final int? initialBytes;

  /// Recibe la ruta y el tamaño guardados al subir, y `(null, null)` al borrar.
  ///
  /// Se devuelven los bytes porque `updateProduct` reescribe la fila completa:
  /// quien use esto tiene que reenviarlos o el tamaño se pierde al guardar.
  final void Function(String? url, int? bytes) onUploaded;

  @override
  State<ModelUploadField> createState() => _ModelUploadFieldState();
}

class _ModelUploadFieldState extends State<ModelUploadField> {
  ConvertedModel? _model;
  String? _fileName;
  bool _converting = false;
  bool _uploading = false;

  String? _savedUrl;
  int? _savedBytes;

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
    } on ModelConversionException catch (e) {
      if (!mounted) return;
      setState(() {
        _model = null;
        _fileName = null;
      });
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
  }

  Future<void> _upload() async {
    final model = _model;
    if (model == null) return;
    final reason = model.overLimitReason;
    if (reason != null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(reason)));
      return;
    }

    setState(() => _uploading = true);
    try {
      final url = await widget.client.staff.uploadProductModel(
        ByteData.sublistView(model.bytes),
        productId: widget.productId,
      );
      if (!mounted) return;
      setState(() {
        _savedUrl = url;
        _savedBytes = model.byteLength;
        _model = null;
        _fileName = null;
      });
      widget.onUploaded(url, model.byteLength);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Modelo subido (${model.sizeLabel})'),
        ),
      );
    } on cuackdra.ServerpodClientException catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('No se pudo subir el modelo: ${e.message}')),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('No se pudo subir el modelo: $e')));
    } finally {
      if (mounted) setState(() => _uploading = false);
    }
  }

  Future<void> _remove() async {
    setState(() => _uploading = true);
    try {
      await widget.client.staff.deleteProductModel(
        productId: widget.productId,
      );
      if (!mounted) return;
      setState(() {
        _savedUrl = null;
        _savedBytes = null;
      });
      widget.onUploaded(null, null);
    } on cuackdra.ServerpodClientException catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('No se pudo quitar el modelo: ${e.message}')),
      );
    } finally {
      if (mounted) setState(() => _uploading = false);
    }
  }

  Future<void> _previewLocal() async {
    final model = _model;
    if (model == null) return;
    await showDialog<void>(
      context: context,
      builder: (_) => ModelPreviewDialog(model: model, title: _fileName),
    );
  }

  /// Previsualiza el modelo que el servidor ya está sirviendo.
  ///
  /// Va por HTTP a propósito: es la comprobación de que la ruta `/models/**` y
  /// los bytes guardados sirven de verdad, no solo de que la conversión local
  /// funciona. Equivalente 3D del `admin_smoke.dart` de imágenes.
  Future<void> _previewServed() async {
    final url = _savedUrl;
    if (url == null) return;
    await showDialog<void>(
      context: context,
      builder: (_) => ModelPreviewDialog.served(
        url: resolveServerAsset(url, widget.client.host),
        title: 'Modelo servido',
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    _savedUrl = widget.initialUrl;
    _savedBytes = widget.initialBytes;
  }

  @override
  void didUpdateWidget(covariant ModelUploadField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.initialUrl != oldWidget.initialUrl) {
      _savedUrl = widget.initialUrl;
      _savedBytes = widget.initialBytes;
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final model = _model;
    final reason = model?.overLimitReason;
    final hasSaved = _savedUrl != null && _savedUrl!.isNotEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (hasSaved) ...[
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      // Un modelo subido antes de que existiera `modelBytes`
                      // llega con el tamaño a null. Decir "0 B" ahí sería
                      // mentira; se omite el tamaño y ya está.
                      _savedBytes != null
                          ? 'En el servidor: ${formatBytes(_savedBytes!)}'
                          : 'En el servidor',
                      style: textTheme.bodyMedium,
                    ),
                    Text(
                      _savedUrl!,
                      style: textTheme.bodySmall,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              FilledButton.tonalIcon(
                onPressed: _uploading ? null : _previewServed,
                icon: const Icon(Icons.cloud_outlined),
                label: const Text('Ver el servido'),
              ),
              const SizedBox(width: 8),
              TextButton.icon(
                onPressed: _uploading ? null : _remove,
                icon: _uploading
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.delete_outline),
                label: const Text('Quitar del servidor'),
              ),
            ],
          ),
          const SizedBox(height: 16),
        ],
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
                onPressed: _previewLocal,
                icon: const Icon(Icons.play_circle_outline),
                label: const Text('Ver sin subir'),
              ),
              const SizedBox(width: 8),
              FilledButton.icon(
                onPressed: (_uploading || model.exceedsLimit)
                    ? null
                    : _upload,
                icon: _uploading
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.cloud_upload_outlined),
                label: Text(hasSaved ? 'Sustituir' : 'Subir modelo'),
              ),
              const SizedBox(width: 8),
              TextButton.icon(
                onPressed: _clear,
                icon: const Icon(Icons.close),
                label: const Text('Descartar'),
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
        ] else if (!_converting && !hasSaved) ...[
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
