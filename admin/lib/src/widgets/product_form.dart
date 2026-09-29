import 'dart:typed_data';

import 'package:cuackdra_client/cuackdra_client.dart' as cuackdra;
import 'package:file_selector/file_selector.dart';
import 'package:flutter/material.dart';

import '../converters/glb_to_fsceneb.dart';
import '../util/assets.dart';
import '../util/formatters.dart';
import 'image_upload_field.dart';
import 'model_upload_field.dart';

/// Formulario crear/editar de pato. Soporta: nombre, serie, precio, descripción
/// corta/larga, badges, categoría, publicado, foto principal y galería.
class ProductFormScreen extends StatefulWidget {
  final cuackdra.Client client;
  final cuackdra.Product? product;
  final List<cuackdra.Category> categories;

  const ProductFormScreen({
    super.key,
    required this.client,
    this.product,
    this.categories = const [],
  });

  @override
  State<ProductFormScreen> createState() => _ProductFormScreenState();
}

class _ProductFormScreenState extends State<ProductFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _name;
  late final TextEditingController _series;
  late final TextEditingController _price;
  late final TextEditingController _descriptionShort;
  late final TextEditingController _descriptionFull;
  late final TextEditingController _badges;
  late final TextEditingController _imageUrl;
  final List<String> _gallery = [];
  cuackdra.Category? _category;
  bool _published = true;
  bool _saving = false;

  /// Modelo 3D ya convertido en memoria por [ModelUploadField], pendiente de
  /// subir. F3/F3 lo envuelven en la llamada al endpoint; mientras tanto solo se
  /// usa para la previsualización local.
  ConvertedModel? _convertedModel;

  cuackdra.Product? get product => widget.product;

  /// `true` cuando el pato que se edita tenía categoría pero esa categoría no
  /// está en la lista, de modo que el desplegable no puede representarla.
  bool get _categoryMissing =>
      product?.categoryId != null && _category == null && !_categoryTouched;

  bool _categoryTouched = false;

  @override
  void initState() {
    super.initState();
    final p = widget.product;
    _name = TextEditingController(text: p?.name ?? '');
    _series = TextEditingController(text: p?.series ?? '');
    _price = TextEditingController(
      text: p == null ? '' : formatCentsForInput(p.priceCents),
    );
    _descriptionShort = TextEditingController(text: p?.descriptionShort ?? '');
    _descriptionFull = TextEditingController(text: p?.descriptionFull ?? '');
    _badges = TextEditingController(text: (p?.badges ?? []).join(', '));
    _imageUrl = TextEditingController(text: p?.imageUrl ?? '');
    _gallery.addAll(p?.gallery ?? []);
    _published = p?.published ?? true;
    if (p?.categoryId != null && widget.categories.isNotEmpty) {
      for (final c in widget.categories) {
        if (c.id == p!.categoryId) {
          _category = c;
          break;
        }
      }
    }
  }

  @override
  void dispose() {
    _name.dispose();
    _series.dispose();
    _price.dispose();
    _descriptionShort.dispose();
    _descriptionFull.dispose();
    _badges.dispose();
    _imageUrl.dispose();
    super.dispose();
  }

  String get _serializeBadges {
    final raw = _badges.text;
    if (raw.trim().isEmpty) return '';
    return raw
        .split(',')
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList()
        .join(',');
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final priceCents = parseEuroToCents(_price.text);
    if (priceCents == null || priceCents <= 0) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Precio inválido')));
      return;
    }

    // Un modelo convertido que no se ha subido se perdería al guardar. Se avisa
    // en vez de fallar la guardado, porque puede que el pato ya tenga el modelo
    // subido en otra sesión y lo que haya en memoria sea solo un reemplazo que
    // el usuario aún no se ha decidido a aplicar.
    if (_convertedModel != null) {
      final proceed = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('El modelo 3D no se ha subido'),
          content: Text(
            'Has convertido un modelo a ${_convertedModel!.sizeLabel} pero no '
            'lo has subido al servidor. Si guardas ahora, se descartará. '
            '¿Guardar igualmente?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Volver'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: const Text('Guardar igualmente'),
            ),
          ],
        ),
      );
      if (proceed != true) return;
    }

    final draft = cuackdra.Product(
      id: product?.id,
      name: _name.text.trim(),
      descriptionShort: _descriptionShort.text.trim(),
      descriptionFull: _descriptionFull.text.trim(),
      series: _series.text.trim(),
      priceCents: priceCents,
      originalPriceCents: product?.originalPriceCents,
      ratingScore: product?.ratingScore ?? 0,
      reviewCount: product?.reviewCount ?? 0,
      cuackPoints: product?.cuackPoints ?? 1,
      imageUrl: _imageUrl.text.trim(),
      gallery: _gallery,
      badges: _serializeBadges.isEmpty ? const [] : _serializeBadges.split(','),
      tintColorHex: product?.tintColorHex,
      serialNumber: product?.serialNumber,
      totalEdition: product?.totalEdition,
      published: _published,
      categoryId: _category?.id,
      category: _category,
    );

    setState(() => _saving = true);
    try {
      final saved = product == null
          ? await widget.client.staff.createProduct(draft)
          : await widget.client.staff.updateProduct(draft);
      if (mounted) {
        Navigator.of(context).pop(saved);
      }
    } catch (e) {
      if (mounted) {
        setState(() => _saving = false);
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('No se pudo guardar: $e')));
      }
    }
  }

  Future<void> _uploadGalleryImage() async {
    const typeGroup = XTypeGroup(
      label: 'Imágenes',
      extensions: ['jpg', 'jpeg', 'png', 'webp', 'gif'],
      mimeTypes: ['image/jpeg', 'image/png', 'image/webp', 'image/gif'],
    );
    final file = await openFile(acceptedTypeGroups: [typeGroup]);
    if (file == null) return;
    try {
      final bytes = await file.readAsBytes();
      final invalid = validateImageUpload(
        fileName: file.name,
        byteLength: bytes.length,
      );
      if (invalid != null) throw StateError(invalid);
      final url = await widget.client.staff.uploadProductImage(
        ByteData.sublistView(bytes),
        imageExtensionOf(file.name),
      );
      if (mounted) setState(() => _gallery.add(url));
    } on cuackdra.ServerpodClientException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('No se pudo subir: ${e.message}')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('No se pudo subir: $e')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: Text(product == null ? 'Nuevo pato' : 'Editar pato'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text('Foto principal', style: textTheme.titleMedium),
                  const SizedBox(height: 2),
                  Text(
                    'Recomendado 1200×1200 (cuadrada). La app la muestra en '
                    'tarjetas y en la ficha sin recortarla.',
                    style: textTheme.bodySmall,
                  ),
                  const SizedBox(height: 8),
                  ImageUploadField(
                    client: widget.client,
                    initialUrl: _imageUrl.text,
                    recommendedSize: kRecommendedProductImageSize,
                    onUploaded: (url) {
                      _imageUrl.text = url;
                      setState(() {});
                    },
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: _imageUrl,
                    decoration: const InputDecoration(
                      labelText: 'URL de la imagen',
                      hintText: 'https://… o la URL devuelta al subir',
                    ),
                  ),
                  const SizedBox(height: 24),
                  TextFormField(
                    controller: _name,
                    decoration: const InputDecoration(labelText: 'Nombre *'),
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? 'Obligatorio' : null,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _series,
                    decoration: const InputDecoration(labelText: 'Serie *'),
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? 'Obligatorio' : null,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _price,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: const InputDecoration(
                      labelText: 'Precio (€) *',
                      prefixIcon: Icon(Icons.euro),
                    ),
                    validator: (v) {
                      if (v == null || v.trim().isEmpty) return 'Obligatorio';
                      final cents = parseEuroToCents(v);
                      if (cents == null || cents <= 0) return 'Precio inválido';
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _descriptionShort,
                    maxLines: 2,
                    decoration: const InputDecoration(
                      labelText: 'Descripción corta',
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _descriptionFull,
                    maxLines: 4,
                    decoration: const InputDecoration(
                      labelText: 'Descripción larga',
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _badges,
                    decoration: const InputDecoration(
                      labelText: 'Badges (separados por coma)',
                      hintText: '¡Nuevo!, Edición limitada',
                    ),
                  ),
                  const SizedBox(height: 16),
                  DropdownButtonFormField<cuackdra.Category>(
                    initialValue: _category,
                    decoration: const InputDecoration(labelText: 'Categoría'),
                    items: widget.categories
                        .map(
                          (c) =>
                              DropdownMenuItem(value: c, child: Text(c.name)),
                        )
                        .toList(),
                    onChanged: (c) => setState(() {
                      _category = c;
                      _categoryTouched = true;
                    }),
                  ),
                  if (_categoryMissing)
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Text(
                        'Este pato pertenece a una categoría que no está en la '
                        'lista: guárdalo solo si quieres quitarla.',
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.error,
                        ),
                      ),
                    ),
                  const SizedBox(height: 16),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Publicado'),
                    value: _published,
                    onChanged: (v) => setState(() => _published = v),
                  ),
                  const SizedBox(height: 24),
                  Text('Modelo 3D', style: textTheme.titleMedium),
                  const SizedBox(height: 2),
                  Text(
                    'Elige un .glb y conviértelo aquí para verlo antes de '
                    'subirlo. La conversión ocurre en tu navegador; el archivo '
                    'no se guarda en el servidor hasta que pulses Subir.',
                    style: textTheme.bodySmall,
                  ),
                  const SizedBox(height: 8),
                  ModelUploadField(
                    onConverted: (model) => setState(
                      () => _convertedModel = model,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text('Galería', style: textTheme.titleMedium),                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final url in _gallery)
                        Chip(
                          label: Text(url, overflow: TextOverflow.ellipsis),
                          onDeleted: () => setState(() => _gallery.remove(url)),
                        ),
                      if (_gallery.isEmpty)
                        const Text('Sin imágenes de galería'),
                    ],
                  ),
                  const SizedBox(height: 16),
                  FilledButton.tonalIcon(
                    onPressed: _saving ? null : _uploadGalleryImage,
                    icon: const Icon(Icons.add_photo_alternate_outlined),
                    label: const Text('Subir a la galería'),
                  ),
                  const SizedBox(height: 32),
                  FilledButton(
                    onPressed: _saving ? null : _save,
                    child: _saving
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Text('Guardar'),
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
