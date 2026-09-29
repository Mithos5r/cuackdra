import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:cuackdra_client/cuackdra_client.dart' as cuackdra;
import 'package:file_selector/file_selector.dart';
import 'package:flutter/material.dart';

import '../util/assets.dart';

/// Botón que permite elegir una imagen local (web/desktop), subirla con
/// `staff.uploadProductImage` y devolver la URL pública vía [onUploaded].
///
/// Si se indica [recommendedSize], al subir el archivo se miden sus píxeles y se
/// avisa (sin bloquear el guardado) si la proporción no encaja con la que usa la
/// app.
class ImageUploadField extends StatefulWidget {
  final cuackdra.Client client;
  final ValueChanged<String> onUploaded;
  final String? initialUrl;

  /// Medidas recomendadas para el hueco donde se va a mostrar la imagen.
  final ui.Size? recommendedSize;

  const ImageUploadField({
    super.key,
    required this.client,
    required this.onUploaded,
    this.initialUrl,
    this.recommendedSize,
  });

  @override
  State<ImageUploadField> createState() => _ImageUploadFieldState();
}

class _ImageUploadFieldState extends State<ImageUploadField> {
  bool _uploading = false;
  String? _url;
  DimensionCheck? _dimensions;

  @override
  void initState() {
    super.initState();
    _url = widget.initialUrl;
  }

  @override
  void didUpdateWidget(ImageUploadField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.initialUrl != oldWidget.initialUrl) {
      _url = widget.initialUrl;
      _dimensions = null;
    }
  }

  Future<void> _pickAndUpload() async {
    const typeGroup = XTypeGroup(
      label: 'Imágenes',
      extensions: ['jpg', 'jpeg', 'png', 'webp', 'gif'],
      mimeTypes: ['image/jpeg', 'image/png', 'image/webp', 'image/gif'],
    );
    final file = await openFile(acceptedTypeGroups: [typeGroup]);
    if (file == null) return;

    setState(() => _uploading = true);
    try {
      final bytes = await file.readAsBytes();
      final invalid = validateImageUpload(
        fileName: file.name,
        byteLength: bytes.length,
      );
      if (invalid != null) throw StateError(invalid);
      final recommended = widget.recommendedSize;
      final dimensions = recommended == null
          ? null
          : await measureImageBytes(bytes, recommended: recommended);
      final url = await widget.client.staff.uploadProductImage(
        ByteData.sublistView(bytes),
        imageExtensionOf(file.name),
      );
      if (!mounted) return;
      setState(() {
        _url = url;
        _dimensions = dimensions;
      });
      widget.onUploaded(url);
    } on cuackdra.ServerpodClientException catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('No se pudo subir la imagen: ${e.message}')),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('No se pudo subir la imagen: $e')));
    } finally {
      if (mounted) {
        setState(() => _uploading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (_url != null && _url!.isNotEmpty) ...[
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              resolveServerAsset(_url!, widget.client.host),
              height: 120,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => Container(
                height: 120,
                color: Theme.of(context).colorScheme.surfaceContainerHighest,
                child: const Center(child: Icon(Icons.broken_image_outlined)),
              ),
            ),
          ),
          const SizedBox(height: 8),
        ],
        OutlinedButton.icon(
          onPressed: _uploading ? null : _pickAndUpload,
          icon: _uploading
              ? const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Icon(Icons.upload_file),
          label: Text(
            _url == null || _url!.isEmpty ? 'Subir imagen' : 'Sustituir',
          ),
        ),
        const SizedBox(height: 4),
        if (_url != null && _url!.isNotEmpty)
          Text(
            _url!,
            style: textTheme.bodySmall,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        if (_dimensions != null) ...[
          const SizedBox(height: 8),
          _DimensionHint(
            check: _dimensions!,
            recommended: widget.recommendedSize!,
          ),
        ],
      ],
    );
  }
}

/// Aviso no bloqueante sobre las medidas de la imagen subida.
class _DimensionHint extends StatelessWidget {
  final DimensionCheck check;
  final ui.Size recommended;

  const _DimensionHint({required this.check, required this.recommended});

  @override
  Widget build(BuildContext context) {
    final ok = check.matches;
    final color = ok ? Colors.green.shade700 : Colors.orange.shade800;
    final recommendedLabel =
        '${recommended.width.toInt()}×'
        '${recommended.height.toInt()}';
    return Tooltip(
      message: ok
          ? 'La proporción encaja con el hueco de la app.'
          : 'La app recorta esta imagen. Se recomienda $recommendedLabel.',
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            ok ? Icons.check_circle_outline : Icons.warning_amber_rounded,
            size: 16,
            color: color,
          ),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              ok
                  ? '${check.sizeLabel} · proporción recomendada'
                  : '${check.sizeLabel} · se recomienda $recommendedLabel',
              style: Theme.of(context).textTheme.bodySmall
                  ?.copyWith(color: color, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}
