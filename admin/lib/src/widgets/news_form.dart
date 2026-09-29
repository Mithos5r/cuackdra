import 'package:cuackdra_client/cuackdra_client.dart' as cuackdra;
import 'package:flutter/material.dart';

import '../util/assets.dart';
import '../util/formatters.dart';
import 'image_upload_field.dart';

/// Alta/edición de una cuacktia. Devuelve la noticia guardada por
/// [Navigator.pop] para que la lista la refresque.
class NewsFormScreen extends StatefulWidget {
  final cuackdra.Client client;
  final cuackdra.NewsArticle? article;

  const NewsFormScreen({super.key, required this.client, this.article});

  @override
  State<NewsFormScreen> createState() => _NewsFormScreenState();
}

class _NewsFormScreenState extends State<NewsFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _title;
  late final TextEditingController _excerpt;
  late final TextEditingController _category;
  late final TextEditingController _imageUrl;
  late DateTime _date;
  bool _published = true;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final a = widget.article;
    _title = TextEditingController(text: a?.title ?? '');
    _excerpt = TextEditingController(text: a?.excerpt ?? '');
    _category = TextEditingController(text: a?.category ?? '');
    _imageUrl = TextEditingController(text: a?.imageUrl ?? '');
    _date = a?.date ?? DateTime.now();
    _published = a?.published ?? true;
  }

  @override
  void dispose() {
    _title.dispose();
    _excerpt.dispose();
    _category.dispose();
    _imageUrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    final article = cuackdra.NewsArticle(
      id: widget.article?.id,
      title: _title.text.trim(),
      excerpt: _excerpt.text.trim(),
      category: _category.text.trim(),
      imageUrl: _imageUrl.text.trim(),
      date: _date,
      published: _published,
      // El orden lo gestiona la pantalla de cuackticias; al crear o editar se
      // deja sin posición para que caiga al final por fecha.
      position: widget.article?.position,
    );
    try {
      final saved = widget.article == null
          ? await widget.client.curation.createNews(article)
          : await widget.client.curation.updateNews(article);
      if (!mounted) return;
      Navigator.of(context).pop(saved);
    } on cuackdra.ServerpodClientException catch (e) {
      if (!mounted) return;
      setState(() => _saving = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('No se pudo guardar: ${e.message}')),
      );
    } catch (e) {
      if (!mounted) return;
      setState(() => _saving = false);
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('No se pudo guardar: $e')));
    }
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(2020),
      lastDate: DateTime(2035),
    );
    if (picked == null) return;
    setState(() {
      _date = DateTime(
        picked.year,
        picked.month,
        picked.day,
        _date.hour,
        _date.minute,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final isNew = widget.article == null;
    return Scaffold(
      appBar: AppBar(title: Text(isNew ? 'Nueva cuacktia' : 'Editar cuacktia')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextFormField(
                    controller: _title,
                    decoration: const InputDecoration(
                      labelText: 'Titular',
                      border: OutlineInputBorder(),
                    ),
                    validator: (v) => (v == null || v.trim().isEmpty)
                        ? 'El titular es obligatorio'
                        : null,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _excerpt,
                    maxLines: 3,
                    decoration: const InputDecoration(
                      labelText: 'Entradilla',
                      border: OutlineInputBorder(),
                    ),
                    validator: (v) => (v == null || v.trim().isEmpty)
                        ? 'La entradilla es obligatoria'
                        : null,
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: _category,
                          decoration: const InputDecoration(
                            labelText: 'Categoría',
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      OutlinedButton.icon(
                        onPressed: _saving ? null : _pickDate,
                        icon: const Icon(Icons.event),
                        label: Text(formatDateTime(_date)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'Imagen de la noticia',
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Recomendado 1200×600 (2:1). La app la recorta a 240×120, así que '
                    'una imagen más cuadrada perderá los lados.',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  const SizedBox(height: 8),
                  ImageUploadField(
                    client: widget.client,
                    initialUrl: _imageUrl.text,
                    recommendedSize: kRecommendedNewsImageSize,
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
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 16),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    value: _published,
                    onChanged: (v) => setState(() => _published = v),
                    title: const Text('Visible en la tienda'),
                    subtitle: const Text(
                      'Si lo desactivas, la cuacktia se guarda como borrador y no sale en la home.',
                    ),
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
