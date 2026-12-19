import 'package:cuackdra_client/cuackdra_client.dart' as cuackdra;
import 'package:material_ui/material_ui.dart';

import '../util/assets.dart';
import '../util/errors.dart';
import '../util/formatters.dart';
import '../widgets/news_form.dart';

/// Sección "Cuackticias": crear, editar, borrar, mostrar/ocultar y ordenar las
/// noticias de la home. El orden guardado es el de las noticias visibles; las
/// ocultas conservan su posición y vuelven al final cuando se muestran.
class NewsEditorScreen extends StatefulWidget {
  final cuackdra.Client client;
  final Listenable? revision;

  const NewsEditorScreen({super.key, required this.client, this.revision});

  @override
  State<NewsEditorScreen> createState() => _NewsEditorScreenState();
}

class _NewsEditorScreenState extends State<NewsEditorScreen> {
  List<cuackdra.NewsArticle> _news = const [];
  List<int> _savedOrder = const [];
  bool _loading = true;
  bool _saving = false;
  Object? _error;
  int _generation = 0;

  List<cuackdra.NewsArticle> get _visible =>
      _news.where((n) => n.published).toList(growable: false);

  List<cuackdra.NewsArticle> get _hidden =>
      _news.where((n) => !n.published).toList(growable: false);

  List<int> get _visibleIds => [
    for (final n in _visible)
      if (n.id != null) n.id!,
  ];

  bool get _isDirty {
    final current = _visibleIds;
    if (current.length != _savedOrder.length) return true;
    for (var i = 0; i < current.length; i++) {
      if (current[i] != _savedOrder[i]) return true;
    }
    return false;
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
      final news = await widget.client.curation.listNews();
      if (!mounted || generation != _generation) return;
      setState(() {
        _news = news;
        _savedOrder = [
          for (final n in news)
            if (n.published && n.id != null) n.id!,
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

  void _reorder(int oldIndex, int newIndex) {
    setState(() {
      final next = [..._visible];
      next.insert(newIndex, next.removeAt(oldIndex));
      _news = [...next, ..._hidden];
    });
  }

  Future<void> _saveOrder() async {
    final ids = _visibleIds;
    if (ids.length != _visible.length) {
      _showError('No se pudo guardar el orden', StateError(
        'Hay cuacktias visibles sin identificador.',
      ));
      return;
    }
    setState(() => _saving = true);
    try {
      await widget.client.curation.setNewsOrder(ids);
      if (!mounted) return;
      setState(() {
        _savedOrder = ids;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Orden de cuacktias guardado.')),
      );
    } catch (e) {
      _showError('No se pudo guardar el orden', e);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _toggleVisibility(cuackdra.NewsArticle article) async {
    final id = article.id;
    if (id == null) {
      _showError('No se pudo cambiar la visibilidad', StateError(
        'La cuacktia no tiene identificador.',
      ));
      return;
    }
    try {
      await widget.client.curation.setNewsVisibility(
        id,
        visible: !article.published,
      );
      if (!mounted) return;
      await _load();
    } catch (e) {
      _showError('No se pudo cambiar la visibilidad', e);
    }
  }

  Future<void> _delete(cuackdra.NewsArticle article) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Borrar cuacktia'),
        content: Text('¿Seguro que quieres borrar "${article.title}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Borrar'),
          ),
        ],
      ),
    );
    if (!mounted || confirmed != true) return;
    final id = article.id;
    if (id == null) {
      _showError('No se pudo borrar', StateError(
        'La cuacktia no tiene identificador.',
      ));
      return;
    }
    try {
      await widget.client.curation.deleteNews(id);
      if (!mounted) return;
      await _load();
    } catch (e) {
      _showError('No se pudo borrar', e);
    }
  }

  Future<void> _openForm([cuackdra.NewsArticle? article]) async {
    final saved = await Navigator.of(context).push<cuackdra.NewsArticle>(
      MaterialPageRoute(
        builder: (_) => NewsFormScreen(client: widget.client, article: article),
      ),
    );
    if (!mounted) return;
    if (saved != null) _load();
  }

  void _showError(String prefix, Object e) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$prefix. ${adminErrorMessage(e)}')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 16, 16, 8),
          child: Row(
            children: [
              Text(
                'Cuackticias',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(width: 12),
              if (_loading)
                const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              else
                Text(
                  '${_visible.length} visibles · ${_hidden.length} borradores',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              const Spacer(),
              IconButton(
                tooltip: 'Recargar',
                icon: const Icon(Icons.refresh),
                onPressed: _saving ? null : _load,
              ),
              FilledButton.icon(
                onPressed: _loading ? null : () => _saveOrder(),
                icon: const Icon(Icons.save),
                label: Text(_isDirty ? 'Guardar orden' : 'Orden guardado'),
              ),
              const SizedBox(width: 8),
              FilledButton.icon(
                onPressed: _loading ? null : () => _openForm(),
                icon: const Icon(Icons.add),
                label: const Text('Nueva cuacktia'),
              ),
            ],
          ),
        ),
        if (_error != null)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Text(
              'No se pudieron cargar las noticias. ${adminErrorMessage(_error)}',
            ),
          ),
        Expanded(
          child: _loading
              ? const Center(child: CircularProgressIndicator())
              : _news.isEmpty
              ? Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text('Todavía no hay cuacktias.'),
                      const SizedBox(height: 8),
                      FilledButton.icon(
                        onPressed: () => _openForm(),
                        icon: const Icon(Icons.add),
                        label: const Text('Crear la primera'),
                      ),
                    ],
                  ),
                )
              : ReorderableListView.builder(
                  buildDefaultDragHandles: false,
                  padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
                  itemCount: _news.length,
                  onReorderItem: _reorder,
                  itemBuilder: (context, index) {
                    final article = _news[index];
                    return _NewsRow(
                      key: ValueKey(article.id ?? article.title),
                      article: article,
                      // Solo las visibles participan en el arrastre: las
                      // ocultas se listan aparte, al final.
                      dragIndex: article.published ? index : null,
                      client: widget.client,
                      onEdit: () => _openForm(article),
                      onDelete: () => _delete(article),
                      onToggleVisibility: () => _toggleVisibility(article),
                    );
                  },
                ),
        ),
        if (!_loading && _hidden.isNotEmpty)
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 12),
            child: Text(
              'Las borradores no salen en la tienda ni se reordenan aquí.',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
      ],
    );
  }
}

class _NewsRow extends StatelessWidget {
  final cuackdra.NewsArticle article;
  final int? dragIndex;
  final cuackdra.Client client;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final VoidCallback onToggleVisibility;

  const _NewsRow({
    super.key,
    required this.article,
    required this.dragIndex,
    required this.client,
    required this.onEdit,
    required this.onDelete,
    required this.onToggleVisibility,
  });

  @override
  Widget build(BuildContext context) {
    final handle = dragIndex == null
        ? const SizedBox(width: 24)
        : ReorderableDragStartListener(
            index: dragIndex!,
            child: const Icon(Icons.drag_handle),
          );
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4),
      child: ListTile(
        leading: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            handle,
            const SizedBox(width: 8),
            _NewsThumb(url: article.imageUrl, client: client),
          ],
        ),
        title: Text(
          article.title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        subtitle: Text(
          '${article.category.isEmpty ? 'Sin categoría' : article.category} · '
          '${formatDateTime(article.date)}',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Tooltip(
              message: article.published
                  ? 'Visible en la tienda (toca para ocultar)'
                  : 'Borrador (toca para mostrar)',
              child: ActionChip(
                visualDensity: VisualDensity.compact,
                backgroundColor: article.published
                    ? Colors.green.shade50
                    : null,
                avatar: Icon(
                  article.published ? Icons.visibility : Icons.visibility_off,
                  size: 16,
                ),
                label: Text(article.published ? 'Visible' : 'Borrador'),
                onPressed: onToggleVisibility,
              ),
            ),
            IconButton(
              tooltip: 'Editar',
              icon: const Icon(Icons.edit_outlined),
              onPressed: onEdit,
            ),
            IconButton(
              tooltip: 'Borrar',
              icon: const Icon(Icons.delete_outline),
              onPressed: onDelete,
            ),
          ],
        ),
      ),
    );
  }
}

class _NewsThumb extends StatelessWidget {
  final String url;
  final cuackdra.Client client;

  const _NewsThumb({required this.url, required this.client});

  @override
  Widget build(BuildContext context) {
    const size = 56.0;
    final fallback = SizedBox(
      width: size,
      height: size,
      child: Icon(
        Icons.campaign_outlined,
        color: Theme.of(context).colorScheme.outline,
      ),
    );
    if (url.isEmpty) return fallback;
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Image.network(
        resolveServerAsset(url, client.host),
        width: size,
        height: size,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => fallback,
      ),
    );
  }
}
