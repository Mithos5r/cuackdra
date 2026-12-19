import 'dart:typed_data';

import 'package:cuackdra_client/cuackdra_client.dart' as cuackdra;
import 'package:file_selector/file_selector.dart';
import 'package:material_ui/material_ui.dart';

import '../util/assets.dart';
import '../util/errors.dart';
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

  /// `null` = usar el valor que ya tiene el pato en el servidor.
  ///
  /// El modelo se sube por su cuenta con `staff.uploadProductModel`, que ya
  /// escribe la fila: guardarlo aquí solo evita que el `updateProduct` de un
  /// guardado posterior lo revierta con el valor viejo.
  String? _modelUrl;
  int? _modelBytes;

  /// `true` cuando [ModelUploadField] ha subido o borrado un modelo en esta
  /// sesión, para no pisarlo con el valor antiguo de la fila.
  bool _hasModelEdit = false;

  /// `null` = dejar el valor que ya tiene el pato.
  bool? _modelAutoRotate;

  /// `true` en cuanto el interruptor se toca, para que un guardado posterior no
  /// lo reinicie con el valor viejo de la fila.
  bool _modelAutoRotateTouched = false;

  final List<_SpecEditor> _specs = [];
  final List<_CareTipEditor> _careTips = [];
  final List<TextEditingController> _retiredControllers = [];
  bool _loadingContent = false;
  Object? _contentError;

  /// Producto ya persistido en esta sesión del formulario.
  ///
  /// Si el alta se completa pero falla el guardado del contenido, un reintento
  /// debe actualizar ese pato en vez de crear otro. Sin esto, el segundo
  /// intento duplicaría el producto.
  cuackdra.Product? _persistedProduct;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // `product` cambia al terminar un guardado; recargar desde la fila solo
    // mientras el usuario no haya tocado el interruptor.
    if (!_modelAutoRotateTouched) {
      _modelAutoRotate = widget.product?.modelAutoRotate;
    }
  }

  cuackdra.Product? get product => _persistedProduct ?? widget.product;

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
    _persistedProduct = p;
    if (p?.categoryId != null && widget.categories.isNotEmpty) {
      for (final c in widget.categories) {
        if (c.id == p!.categoryId) {
          _category = c;
          break;
        }
      }
    }
    if (p?.id != null) {
      _loadContent(p!.id!);
    } else {
      // Defaults for new product
      _specs.add(_SpecEditor());
      _careTips.add(_CareTipEditor());
    }
  }

  Future<void> _loadContent(int productId) async {
    setState(() {
      _loadingContent = true;
      _contentError = null;
    });
    try {
      final content = await widget.client.staff.getProductContent(
        productId: productId,
      );
      if (!mounted) return;
      _replaceContent(
        specs: content.specs.isEmpty
            ? [_SpecEditor()]
            : [for (final row in content.specs) _SpecEditor.fromRow(row)],
        careTips: content.careTips.isEmpty
            ? [_CareTipEditor()]
            : [for (final row in content.careTips) _CareTipEditor.fromRow(row)],
      );
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _loadingContent = false;
        _contentError = error;
      });
    }
  }

  /// Sustituye las filas del formulario sin perder los controladores antiguos
  /// antes de que el árbol de widgets deje de usarlos.
  void _replaceContent({
    required List<_SpecEditor> specs,
    required List<_CareTipEditor> careTips,
  }) {
    final oldControllers = <TextEditingController>[
      for (final row in _specs) ...[row.label, row.value],
      for (final row in _careTips) row.tip,
    ];
    setState(() {
      _specs
        ..clear()
        ..addAll(specs);
      _careTips
        ..clear()
        ..addAll(careTips);
      _loadingContent = false;
      _contentError = null;
    });
    _retiredControllers.addAll(oldControllers);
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
    for (final row in _specs) {
      row.dispose();
    }
    for (final row in _careTips) {
      row.dispose();
    }
    for (final controller in _retiredControllers) {
      controller.dispose();
    }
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
    if (_saving || _loadingContent || _contentError != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Espera a que el contenido termine de cargar'),
        ),
      );
      return;
    }
    if (!_formKey.currentState!.validate()) return;
    if (!_validateContent()) return;
    final priceCents = parseEuroToCents(_price.text);
    if (priceCents == null || priceCents <= 0) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Precio inválido')));
      return;
    }

    final current = product;
    final draft = cuackdra.Product(
      id: current?.id,
      name: _name.text.trim(),
      descriptionShort: _descriptionShort.text.trim(),
      descriptionFull: _descriptionFull.text.trim(),
      series: _series.text.trim(),
      priceCents: priceCents,
      originalPriceCents: current?.originalPriceCents,
      ratingScore: current?.ratingScore ?? 0,
      reviewCount: current?.reviewCount ?? 0,
      cuackPoints: current?.cuackPoints ?? 1,
      imageUrl: _imageUrl.text.trim(),
      gallery: _gallery,
      badges: _serializeBadges.isEmpty ? const [] : _serializeBadges.split(','),
      tintColorHex: current?.tintColorHex,
      serialNumber: current?.serialNumber,
      totalEdition: current?.totalEdition,
      published: _published,
      categoryId: _category?.id,
      category: _category,
      // El modelo lo sube `ModelUploadField` por su cuenta, pero `updateProduct`
      // reescribe la fila entera: sin reenviar estos campos, guardar el pato
      // después de subir un modelo lo borraría.
      modelUrl: _hasModelEdit ? _modelUrl : current?.modelUrl,
      modelBytes: _hasModelEdit ? _modelBytes : current?.modelBytes,
      modelAutoRotate: _modelAutoRotate,
    );

    setState(() => _saving = true);
    cuackdra.Product? saved;
    try {
      saved = current == null
          ? await widget.client.staff.createProduct(draft)
          : await widget.client.staff.updateProduct(draft);
      if (!mounted) return;
      // Se guarda antes de escribir el contenido para que un fallo posterior
      // no haga que el reintento vuelva a crear el producto.
      setState(() => _persistedProduct = saved);
      final content = cuackdra.ProductContent(
        product: saved,
        specs: [
          for (final row in _specs)
            cuackdra.ProductSpecRow(
              label: row.label.text.trim(),
              value: row.value.text.trim(),
            ),
        ],
        careTips: [
          for (final row in _careTips)
            cuackdra.CareTipRow(tip: row.tip.text.trim()),
        ],
      );
      await widget.client.staff.saveProductContent(
        productId: saved.id!,
        content: content,
      );
      if (mounted) {
        Navigator.of(context).pop(saved);
      }
    } catch (e) {
      if (mounted) {
        setState(() => _saving = false);
        final detail = adminErrorMessage(e);
        final message = saved == null
            ? 'No se pudo guardar. $detail'
            : 'El pato se guardó, pero no se pudo guardar su contenido. '
                  'Reintenta para completarlo. $detail';
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(message)));
      }
    }
  }

  bool _validateContent() {
    if (_loadingContent || _contentError != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Espera a que el contenido termine de cargar'),
        ),
      );
      return false;
    }
    if (_specs.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Añade al menos una especificación')),
      );
      return false;
    }
    for (final s in _specs) {
      if (s.label.text.trim().isEmpty || s.value.text.trim().isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Completa todas las especificaciones (etiqueta y valor)',
            ),
          ),
        );
        return false;
      }
    }
    if (_careTips.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Añade al menos un cuidado')),
      );
      return false;
    }
    for (final c in _careTips) {
      if (c.tip.text.trim().isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Completa todos los cuidados')),
        );
        return false;
      }
    }
    return true;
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
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('No se pudo subir. ${adminErrorMessage(e)}'),
          ),
        );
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
                    'no se guarda en el servidor hasta que pulses Subir. El '
                    'límite son 4 MB ya convertidos, así que un .glb por debajo '
                    'de 4 MB puede pasarse.',
                    style: textTheme.bodySmall,
                  ),
                  const SizedBox(height: 8),
                  if (product?.modelUrl != null)
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      value: _modelAutoRotate ?? false,
                      title: const Text('Girar solo'),
                      subtitle: Text(
                        'El pato gira despacio solo. Se guarda al pulsar '
                        'Guardar.',
                        style: textTheme.bodySmall,
                      ),
                      onChanged: (value) => setState(() {
                        _modelAutoRotate = value;
                        _modelAutoRotateTouched = true;
                      }),
                    ),
                  // El modelo solo se puede subir a un pato que ya tiene id,
                  // así que se crea primero. Mientras tanto se puede convertir
                  // y previsualizar, que es lo que se hace en un pato nuevo.
                  if (product?.id == null)
                    const Text(
                      'Guarda el pato una vez para poder subirle un modelo 3D. '
                      'Mientras tanto puedes convertirlo y verlo aquí.',
                    )
                  else
                    ModelUploadField(
                      client: widget.client,
                      productId: product!.id!,
                      initialUrl: product?.modelUrl,
                      initialBytes: product?.modelBytes,
                      onUploaded: (url, bytes) {
                        setState(() {
                          _modelUrl = url;
                          _modelBytes = bytes;
                          _hasModelEdit = true;
                          if (url == null) {
                            // El servidor pone los tres campos a null al
                            // borrar. Si aquí se dejara el interruptor en
                            // true, el siguiente Guardar volvería a escribir
                            // modelAutoRotate sin modelo detrás.
                            _modelAutoRotate = false;
                            _modelAutoRotateTouched = true;
                          }
                        });
                      },
                    ),
                  if (product?.modelUrl != null && !_hasModelEdit) ...[
                    const SizedBox(height: 8),
                    Text(
                      'Modelo guardado: ${product!.modelUrl}',
                      style: textTheme.bodySmall,
                    ),
                  ],

                  const SizedBox(height: 24),
                  Text('Especificaciones *', style: textTheme.titleMedium),
                  if (_loadingContent)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 8),
                      child: LinearProgressIndicator(),
                    )
                  else if (_contentError != null) ...[
                    const SizedBox(height: 8),
                    Text(
                      'No se pudo cargar el contenido del pato. '
                      '${adminErrorMessage(_contentError)}',
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.error,
                      ),
                    ),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: TextButton.icon(
                        onPressed: product?.id == null
                            ? null
                            : () => _loadContent(product!.id!),
                        icon: const Icon(Icons.refresh),
                        label: const Text('Reintentar carga'),
                      ),
                    ),
                  ] else ...[
                    for (int i = 0; i < _specs.length; i++) ...[
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: TextFormField(
                              controller: _specs[i].label,
                              maxLength: _SpecEditor.labelMaxLength,
                              decoration: InputDecoration(
                                labelText: 'Etiqueta ${i + 1}',
                              ),
                              validator: (v) => (v == null || v.trim().isEmpty)
                                  ? 'Obligatorio'
                                  : null,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            flex: 2,
                            child: TextFormField(
                              controller: _specs[i].value,
                              maxLength: _SpecEditor.valueMaxLength,
                              decoration: InputDecoration(
                                labelText: 'Valor ${i + 1}',
                              ),
                              validator: (v) => (v == null || v.trim().isEmpty)
                                  ? 'Obligatorio'
                                  : null,
                            ),
                          ),
                          IconButton(
                            tooltip: 'Eliminar especificación',
                            icon: const Icon(Icons.delete_outline),
                            onPressed: _specs.length <= 1
                                ? null
                                : () => setState(() {
                                    final removed = _specs.removeAt(i);
                                    _retiredControllers.addAll([
                                      removed.label,
                                      removed.value,
                                    ]);
                                  }),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                    ],
                    Align(
                      alignment: Alignment.centerLeft,
                      child: TextButton.icon(
                        onPressed: () =>
                            setState(() => _specs.add(_SpecEditor())),
                        icon: const Icon(Icons.add),
                        label: const Text('Añadir especificación'),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text('Cuidados *', style: textTheme.titleMedium),
                    for (int i = 0; i < _careTips.length; i++) ...[
                      Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              controller: _careTips[i].tip,
                              maxLength: _CareTipEditor.maxLength,
                              decoration: InputDecoration(
                                labelText: 'Cuidado ${i + 1}',
                              ),
                              validator: (v) => (v == null || v.trim().isEmpty)
                                  ? 'Obligatorio'
                                  : null,
                            ),
                          ),
                          IconButton(
                            tooltip: 'Eliminar cuidado',
                            icon: const Icon(Icons.delete_outline),
                            onPressed: _careTips.length <= 1
                                ? null
                                : () => setState(() {
                                    final removed = _careTips.removeAt(i);
                                    _retiredControllers.add(removed.tip);
                                  }),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                    ],
                    Align(
                      alignment: Alignment.centerLeft,
                      child: TextButton.icon(
                        onPressed: () =>
                            setState(() => _careTips.add(_CareTipEditor())),
                        icon: const Icon(Icons.add),
                        label: const Text('Añadir cuidado'),
                      ),
                    ),
                  ],
                  const SizedBox(height: 24),
                  Text('Galería', style: textTheme.titleMedium),
                  const SizedBox(height: 8),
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
                    onPressed:
                        _saving || _loadingContent || _contentError != null
                        ? null
                        : _save,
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

/// Fila editable de especificación con controladores propios.
///
/// Los controladores viven en la fila (no en `initialValue`) para que borrar
/// una fila intermedia no reutilice el texto de la anterior por índice.
class _SpecEditor {
  static const int labelMaxLength = 60;
  static const int valueMaxLength = 200;

  _SpecEditor({String label = '', String value = ''})
    : label = TextEditingController(text: label),
      value = TextEditingController(text: value);

  factory _SpecEditor.fromRow(cuackdra.ProductSpecRow row) =>
      _SpecEditor(label: row.label, value: row.value);

  final TextEditingController label;
  final TextEditingController value;

  void dispose() {
    label.dispose();
    value.dispose();
  }
}

/// Fila editable de cuidado con controlador propio.
class _CareTipEditor {
  static const int maxLength = 200;

  _CareTipEditor({String tip = ''}) : tip = TextEditingController(text: tip);

  factory _CareTipEditor.fromRow(cuackdra.CareTipRow row) =>
      _CareTipEditor(tip: row.tip);

  final TextEditingController tip;

  void dispose() {
    tip.dispose();
  }
}
