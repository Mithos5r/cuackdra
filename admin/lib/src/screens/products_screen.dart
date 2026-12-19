import 'package:cuackdra_client/cuackdra_client.dart' as cuackdra;
import 'package:material_ui/material_ui.dart';

import '../util/assets.dart';
import '../util/errors.dart';
import '../util/formatters.dart';
import '../widgets/product_form.dart';

/// Sección "Patos": lista todos los productos (publicados y no), permite
/// crear/editar y hacer soft delete (publicar/despublicar). Se recarga en vivo
/// ante cambios del catálogo publicados por [revision].
class ProductsScreen extends StatefulWidget {
  final cuackdra.Client client;
  final Listenable? revision;

  const ProductsScreen({super.key, required this.client, this.revision});

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  List<cuackdra.Product>? _products;
  Object? _productsError;
  bool _loading = false;
  final List<cuackdra.Category> _categories = [];
  Object? _categoriesError;

  @override
  void initState() {
    super.initState();
    _loadProducts();
    _loadCategories();
    widget.revision?.addListener(_loadProducts);
  }

  @override
  void dispose() {
    widget.revision?.removeListener(_loadProducts);
    super.dispose();
  }

  void _loadProducts() {
    if (!mounted) return;
    setState(() => _loading = true);
    _fetch().then((list) {
      if (!mounted) return;
      setState(() {
        _products = list;
        _productsError = null;
        _loading = false;
      });
    }).catchError((Object e) {
      if (!mounted) return;
      setState(() {
        _productsError = e;
        _loading = false;
      });
    });
  }

  Future<List<cuackdra.Product>> _fetch() async {
    const pageSize = 100;
    final page = await widget.client.staff.listProducts(
      page: 0,
      pageSize: pageSize,
      includeUnpublished: true,
    );
    final list = List<cuackdra.Product>.from(page.items);
    var hasMore = page.hasMore;
    var next = 1;
    while (hasMore) {
      final p = await widget.client.staff.listProducts(
        page: next,
        pageSize: pageSize,
        includeUnpublished: true,
      );
      list.addAll(p.items);
      hasMore = p.hasMore;
      next++;
    }
    return list;
  }

  Future<void> _loadCategories() async {
    try {
      final categories = await widget.client.staff.listCategories();
      if (!mounted) return;
      setState(() {
        _categories
          ..clear()
          ..addAll(categories);
        _categoriesError = null;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _categoriesError = e);
    }
  }

  Future<void> _openForm([cuackdra.Product? product]) async {
    if (_categoriesError != null) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'No se pudieron cargar las categorías. '
            '${adminErrorMessage(_categoriesError)}',
          ),
        ),
      );
      return;
    }
    final created = await Navigator.of(context).push<cuackdra.Product>(
      MaterialPageRoute(
        builder: (_) => ProductFormScreen(
          client: widget.client,
          product: product,
          categories: _categories,
        ),
      ),
    );
    if (!mounted) return;
    if (created != null) _loadProducts();
  }

  Future<void> _togglePublished(cuackdra.Product product) async {
    try {
      await widget.client.staff.updateProduct(
        product.copyWith(published: !product.published),
      );
      if (!mounted) return;
      _loadProducts();
    } catch (e) {
      _showError(e);
    }
  }

  void _showError(Object e) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('No se pudo actualizar el pato. ${adminErrorMessage(e)}')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 16, 16, 8),
          child: Row(
            children: [
              Text('Patos', style: Theme.of(context).textTheme.headlineMedium),
              const Spacer(),
              IconButton(
                tooltip: 'Recargar',
                icon: const Icon(Icons.refresh),
                onPressed: _loadProducts,
              ),
              FilledButton.icon(
                onPressed: () => _openForm(),
                icon: const Icon(Icons.add),
                label: const Text('Nuevo pato'),
              ),
            ],
          ),
        ),
        Expanded(child: _buildList()),
      ],
    );
  }

  Widget _buildList() {
    if (_products == null && _loading) {
      return Center(
        child: Semantics(
          label: 'Cargando patos',
          liveRegion: true,
          child: CircularProgressIndicator(),
        ),
      );
    }
    if (_productsError != null && _products == null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'No se pudieron cargar los productos. '
              '${adminErrorMessage(_productsError)}',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            OutlinedButton(
              onPressed: _loadProducts,
              child: const Text('Reintentar'),
            ),
          ],
        ),
      );
    }
    final products = _products ?? const <cuackdra.Product>[];
    if (products.isEmpty && !_loading) {
      return const Center(child: Text('No hay productos.'));
    }
    return Stack(
      children: [
        ListView.separated(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
          itemCount: products.length,
          separatorBuilder: (_, _) => const SizedBox(height: 8),
          itemBuilder: (context, i) {
            final p = products[i];
            return Card(
              child: ListTile(
                leading: p.imageUrl.isNotEmpty
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(
                          resolveServerAsset(p.imageUrl, widget.client.host),
                          width: 48,
                          height: 48,
                          fit: BoxFit.cover,
                          errorBuilder: (_, _, _) => SizedBox(
                            width: 48,
                            height: 48,
                            child: Icon(
                              Icons.egg_alt,
                              color: Theme.of(context).colorScheme.outline,
                            ),
                          ),
                        ),
                      )
                    : SizedBox(
                        width: 48,
                        height: 48,
                        child: Icon(
                          Icons.egg_alt,
                          color: Theme.of(context).colorScheme.outline,
                        ),
                      ),
                title: Text(p.name),
                subtitle: Text('${formatCents(p.priceCents)} · ${p.series}'),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _PublishedChip(
                      published: p.published,
                      onToggle: () => _togglePublished(p),
                    ),
                    IconButton(
                      tooltip: 'Editar',
                      icon: const Icon(Icons.edit_outlined),
                      onPressed: () => _openForm(p),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
        if (_loading)
          const Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: LinearProgressIndicator(),
          ),
      ],
    );
  }
}

class _PublishedChip extends StatelessWidget {
  final bool published;
  final VoidCallback onToggle;

  const _PublishedChip({required this.published, required this.onToggle});

  @override
  Widget build(BuildContext context) {
    final color = published
        ? Colors.green.shade700
        : Theme.of(context).colorScheme.outline;
    return Tooltip(
      message: published
          ? 'Publicado (toca para despublicar)'
          : 'No publicado (toca para publicar)',
      child: ActionChip(
        visualDensity: VisualDensity.compact,
        backgroundColor: published ? Colors.green.shade50 : null,
        avatar: Icon(
          published ? Icons.visibility : Icons.visibility_off,
          size: 16,
          color: color,
        ),
        label: Text(
          published ? 'Publicado' : 'Borrador',
          style: TextStyle(color: color),
        ),
        onPressed: onToggle,
      ),
    );
  }
}
