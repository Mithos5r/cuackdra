import 'package:cuackdra_client/cuackdra_client.dart' as cuackdra;
import 'package:material_ui/material_ui.dart';

import '../util/assets.dart';
import '../util/errors.dart';
import '../util/formatters.dart';

/// Las tres listas de patos que el panel puede curar, con el slug que usa
/// [cuackdra.EndpointCuration] y el texto que explica su fallback en el
/// servidor cuando la lista está vacía.
enum CuratedShelf {
  novedades(
    slug: 'novedades',
    title: 'Novedades',
    subtitle: 'Lo último que entra en la tienda. Sin curationado se muestran los 4 patos más recientes.',
  ),
  masVendidos(
    slug: 'mas_vendidos',
    title: 'Más vendidos',
    subtitle: 'Se precarga con las unidades realmente vendidas. Sin curationado se muestran los 4 mejor valorados.',
  ),
  favoritos(
    slug: 'favoritos',
    title: 'Favoritos (Amor Patónico)',
    subtitle: 'Lista propia de la sección "Amor Patónico". Vacía = la sección recommends los más vendidos.',
  );

  const CuratedShelf({
    required this.slug,
    required this.title,
    required this.subtitle,
  });

  final String slug;
  final String title;
  final String subtitle;

  /// Si la lista se puede precargar con las ventas reales del almacén.
  bool get supportsSalesPreload => this == CuratedShelf.masVendidos;
}

/// Editor de una lista curada de la home: buscador sobre el catálogo, selección
/// de patos y orden con arrastrar. Guarda con `curation.setShelf`, que sustituye
/// la lista completa, así que el botón "Guardar" solo se habilita si algo cambió.
///
/// Los patos despublicados se pueden mantener en la lista (para no perder el
/// trabajo si alguien los despublica por error) pero se marcan como borrador y
/// el servidor los deja fuera de la home.
class ShelfEditorScreen extends StatefulWidget {
  final cuackdra.Client client;
  final CuratedShelf shelf;
  final Listenable? revision;

  const ShelfEditorScreen({
    super.key,
    required this.client,
    required this.shelf,
    this.revision,
  });

  @override
  State<ShelfEditorScreen> createState() => _ShelfEditorScreenState();
}

class _ShelfEditorScreenState extends State<ShelfEditorScreen> {
  final _searchController = TextEditingController();

  List<cuackdra.Product> _catalog = const [];
  List<cuackdra.Product> _selected = const [];
  List<int> _savedIds = const [];
  String _query = '';
  bool _loading = true;
  bool _saving = false;
  Object? _error;
  int _generation = 0;

  bool get _isDirty {
    final current = _selected.map((p) => p.id).toList(growable: false);
    if (current.length != _savedIds.length) return true;
    for (var i = 0; i < current.length; i++) {
      if (current[i] != _savedIds[i]) return true;
    }
    return false;
  }

  List<cuackdra.Product> get _filteredCatalog {
    final query = _query.trim().toLowerCase();
    if (query.isEmpty) return _catalog;
    return _catalog
        .where(
          (p) =>
              p.name.toLowerCase().contains(query) ||
              p.series.toLowerCase().contains(query),
        )
        .toList(growable: false);
  }

  @override
  void initState() {
    super.initState();
    _load();
    widget.revision?.addListener(_load);
  }

  @override
  void dispose() {
    widget.revision?.removeListener(_load);
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    if (!mounted) return;
    final generation = ++_generation;
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final products = await _fetchCatalog();
      final ids = await widget.client.curation.listShelf(widget.shelf.slug);
      final byId = <int, cuackdra.Product>{
        for (final p in products)
          if (p.id != null) p.id!: p,
      };
      if (!mounted || generation != _generation) return;
      setState(() {
        _catalog = products;
        _savedIds = ids;
        _selected = [
          for (final id in ids)
            if (byId[id] != null) byId[id]!,
        ];
        _loading = false;
      });
    } catch (e) {
      if (!mounted || generation != _generation) return;
      setState(() {
        _error = e;
        _loading = false;
      });
    }
  }

  Future<List<cuackdra.Product>> _fetchCatalog() async {
    const pageSize = 100;
    var page = await widget.client.staff.listProducts(
      page: 0,
      pageSize: pageSize,
      includeUnpublished: true,
    );
    final list = List<cuackdra.Product>.from(page.items);
    var next = 1;
    while (page.hasMore) {
      page = await widget.client.staff.listProducts(
        page: next,
        pageSize: pageSize,
        includeUnpublished: true,
      );
      list.addAll(page.items);
      next++;
    }
    return list;
  }

  void _add(cuackdra.Product product) {
    if (_selected.any((p) => p.id == product.id)) return;
    setState(() => _selected = [..._selected, product]);
  }

  void _removeAt(int index) {
    setState(() {
      _selected = [
        for (var i = 0; i < _selected.length; i++)
          if (i != index) _selected[i],
      ];
    });
  }

  /// [oldIndex] y [newIndex] llegan ya ajustados por `onReorderItem`, así que
  /// el elemento se mueve tal cual.
  void _reorder(int oldIndex, int newIndex) {
    setState(() {
      final next = [..._selected];
      next.insert(newIndex, next.removeAt(oldIndex));
      _selected = next;
    });
  }

  Future<void> _preloadTopSellers() async {
    setState(() => _saving = true);
    try {
      final top = await widget.client.curation.topSellers(limit: 12);
      final byId = {
        for (final p in _catalog)
          if (p.id != null) p.id!: p,
      };
      if (!mounted) return;
      setState(() {
        _selected = [
          for (final entry in top)
            if (entry.product.id != null &&
                byId[entry.product.id] != null)
              byId[entry.product.id]!,
        ];
      });
      if (top.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('No hay ventas registradas todavía.')),
        );
      }
    } catch (e) {
      _showError('No se pudieron leer las ventas', e);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _save() async {
    final ids = [
      for (final p in _selected)
        if (p.id != null) p.id!,
    ];
    setState(() => _saving = true);
    try {
      await widget.client.curation.setShelf(widget.shelf.slug, ids);
      if (!mounted) return;
      setState(() {
        _savedIds = ids;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${widget.shelf.title} guardada.')),
      );
    } catch (e) {
      _showError('No se pudo guardar la lista', e);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  void _showError(String prefix, Object e) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$prefix. ${adminErrorMessage(e)}')),
    );
  }

  @override
  Widget build(BuildContext context) {
    // La cabecera se pinta siempre: mientras carga (o si la carga falla) hay que
    // saber qué lista se está editando.
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _header(context),
        Expanded(child: _body(context)),
      ],
    );
  }

  Widget _header(BuildContext context) {
    final busy = _saving || _loading;
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 16, 16, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                widget.shelf.title,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(width: 12),
              if (_loading)
                const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              else if (_error != null)
                const Chip(
                  avatar: Icon(Icons.error_outline, size: 16),
                  label: Text('Sin datos'),
                )
              else if (_selected.isEmpty)
                const Tooltip(
                  message:
                      'Sin curationado: la tienda usa su lista por defecto',
                  child: Chip(
                    avatar: Icon(Icons.auto_awesome, size: 16),
                    label: Text('Por defecto'),
                  ),
                )
              else
                Chip(label: Text('${_selected.length} patos')),
              const Spacer(),
              IconButton(
                tooltip: 'Recargar',
                icon: const Icon(Icons.refresh),
                onPressed: busy ? null : _load,
              ),
              if (widget.shelf.supportsSalesPreload)
                OutlinedButton.icon(
                  onPressed: busy ? null : _preloadTopSellers,
                  icon: const Icon(Icons.auto_graph),
                  label: const Text('Precargar con ventas'),
                ),
              const SizedBox(width: 8),
              FilledButton.icon(
                onPressed: (busy || !_isDirty) ? null : _save,
                icon: _saving
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.save),
                label: Text(_isDirty ? 'Guardar cambios' : 'Guardado'),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            widget.shelf.subtitle,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }

  Widget _body(BuildContext context) {
    if (_loading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_error != null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'No se pudo cargar la lista. ${adminErrorMessage(_error)}',
            ),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: _load,
              icon: const Icon(Icons.refresh),
              label: const Text('Reintentar'),
            ),
          ],
        ),
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 8, 12, 8),
                child: TextField(
                  controller: _searchController,
                  onChanged: (value) => setState(() => _query = value),
                  decoration: InputDecoration(
                    isDense: true,
                    prefixIcon: const Icon(Icons.search),
                    hintText: 'Buscar patos por nombre o serie',
                    border: const OutlineInputBorder(),
                    suffixIcon: _query.isEmpty
                        ? null
                        : IconButton(
                            tooltip: 'Limpiar',
                            icon: const Icon(Icons.close),
                            onPressed: () {
                              _searchController.clear();
                              setState(() => _query = '');
                            },
                          ),
                  ),
                ),
              ),
              Expanded(
                child: _ProductPickList(
                  client: widget.client,
                  products: _filteredCatalog,
                  selectedIds: {
                    for (final p in _selected)
                      if (p.id != null) p.id!,
                  },
                  onAdd: _add,
                  emptyLabel: _query.isEmpty
                      ? 'No hay patos en el catálogo.'
                      : 'Ningún pato coincide con la búsqueda.',
                ),
              ),
            ],
          ),
        ),
        const VerticalDivider(thickness: 1, width: 1),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 8, 24, 8),
                child: Row(
                  children: [
                    Text(
                      'En la lista',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'arrastra para reordenar',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              Expanded(
                child: _selected.isEmpty
                    ? Center(
                        child: Padding(
                          padding: const EdgeInsets.all(24),
                          child: Text(
                            'Añade patos desde la izquierda o usa '
                            '"Precargar con ventas".',
                            textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ),
                      )
                    : ReorderableListView.builder(
                        buildDefaultDragHandles: false,
                        padding: const EdgeInsets.fromLTRB(12, 0, 24, 24),
                        itemCount: _selected.length,
                        onReorderItem: _reorder,
                        itemBuilder: (context, index) {
                          final product = _selected[index];
                          return _ShelfRow(
                            key: ValueKey(product.id),
                            index: index,
                            product: product,
                            client: widget.client,
                            onRemove: () => _removeAt(index),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Catálogo disponible: cada fila añade el pato a la lista.
class _ProductPickList extends StatelessWidget {
  final cuackdra.Client client;
  final List<cuackdra.Product> products;
  final Set<int> selectedIds;
  final ValueChanged<cuackdra.Product> onAdd;
  final String emptyLabel;

  const _ProductPickList({
    required this.client,
    required this.products,
    required this.selectedIds,
    required this.onAdd,
    required this.emptyLabel,
  });

  @override
  Widget build(BuildContext context) {
    if (products.isEmpty) {
      return Center(child: Text(emptyLabel));
    }
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(24, 0, 12, 24),
      itemCount: products.length,
      itemBuilder: (context, index) {
        final product = products[index];
        final already = selectedIds.contains(product.id);
        return ListTile(
          dense: true,
          contentPadding: EdgeInsets.zero,
          leading: ProductThumb(product: product, size: 40, client: client),
          title: Text(
            product.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          subtitle: Text(
            '${formatCents(product.priceCents)} · ${product.series}'
            '${product.published ? '' : ' · Borrador'}',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          trailing: IconButton(
            tooltip: already ? 'Ya está en la lista' : 'Añadir a la lista',
            icon: Icon(already ? Icons.check_circle : Icons.add_circle_outline),
            color: already ? Colors.green.shade700 : null,
            onPressed: already ? null : () => onAdd(product),
          ),
        );
      },
    );
  }
}

/// Fila de la lista curada: posición, pato y acciones de quitar/reordenar.
class _ShelfRow extends StatelessWidget {
  final int index;
  final cuackdra.Product product;
  final cuackdra.Client client;
  final VoidCallback onRemove;

  const _ShelfRow({
    super.key,
    required this.index,
    required this.product,
    required this.client,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    final subtitle = '${formatCents(product.priceCents)} · ${product.series}';
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4),
      child: ListTile(
        dense: true,
        leading: ReorderableDragStartListener(
          index: index,
          child: const Padding(
            padding: EdgeInsets.only(right: 8),
            child: Icon(Icons.drag_handle),
          ),
        ),
        title: Text(product.name, maxLines: 1, overflow: TextOverflow.ellipsis),
        subtitle: Text(subtitle, maxLines: 1, overflow: TextOverflow.ellipsis),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (!product.published)
              const Tooltip(
                message: 'Borrador: no se mostrará en la tienda',
                child: Chip(
                  visualDensity: VisualDensity.compact,
                  avatar: Icon(Icons.visibility_off, size: 16),
                  label: Text('Borrador'),
                ),
              ),
            IconButton(
              tooltip: 'Quitar de la lista',
              icon: const Icon(Icons.remove_circle_outline),
              onPressed: onRemove,
            ),
          ],
        ),
      ),
    );
  }
}

/// Miniatura reutilizable del catálogo; cae a un icono si la imagen falla.
class ProductThumb extends StatelessWidget {
  final cuackdra.Product product;
  final double size;
  final cuackdra.Client? client;

  const ProductThumb({
    super.key,
    required this.product,
    this.size = 48,
    this.client,
  });

  @override
  Widget build(BuildContext context) {
    final fallback = SizedBox(
      width: size,
      height: size,
      child: Icon(Icons.egg_alt, color: Theme.of(context).colorScheme.outline),
    );
    if (product.imageUrl.isEmpty) return fallback;
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Image.network(
        resolveServerAsset(product.imageUrl, client?.host ?? ''),
        width: size,
        height: size,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => fallback,
      ),
    );
  }
}
