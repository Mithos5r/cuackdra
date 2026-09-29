import 'package:serverpod/serverpod.dart' hide Order;

import '../generated/protocol.dart';
import 'curated_shelf_query.dart';
import 'curated_shelf_slugs.dart';

/// Construye el feed de la home respetanto la curaduría del panel de
/// administración.
///
/// Vive fuera de [HomeEndpoint] a propósito: los endpoints de Serverpod solo
/// admiten firmas simples (sin closures ni parámetros de tipo función), así que
/// la lógica de fallbacks se queda aquí.
class HomeFeedBuilder {
  const HomeFeedBuilder._();

  /// Número de patos que muestra cada lista de la home por defecto.
  static const defaultShelfSize = 4;

  /// Número de noticias por defecto cuando no hay curaduría.
  static const defaultNewsSize = 3;

  static Future<HomeFeed> build(Session session) async {
    final novedades = await _curatedOrDefault(
      session,
      CuratedShelfSlugs.novedades,
      () => _defaultNovedades(session),
    );
    final masVendidos = await _curatedOrDefault(
      session,
      CuratedShelfSlugs.masVendidos,
      () => _defaultMasVendidos(session),
    );
    final favoritos = await CuratedShelfQuery.products(
      session,
      CuratedShelfSlugs.favoritos,
    );
    final cuackticias = await _news(session);

    return HomeFeed(
      novedades: novedades,
      masVendidos: masVendidos,
      favoritos: favoritos,
      cuackticias: cuackticias,
    );
  }

  /// Si el admin curó la lista [slug] manda su orden; si no, se sirve
  /// [fallback] para que la home nunca quede vacía.
  static Future<List<Product>> _curatedOrDefault(
    Session session,
    String slug,
    Future<List<Product>> Function() fallback,
  ) async {
    final curated = await CuratedShelfQuery.products(session, slug);
    if (curated.isNotEmpty) return curated;
    return fallback();
  }

  /// Por defecto: los [defaultShelfSize] patos creados más recientemente.
  static Future<List<Product>> _defaultNovedades(Session session) {
    return Product.db.find(
      session,
      where: (t) => t.published.equals(true),
      orderByList: (t) => [t.id.desc()],
      limit: defaultShelfSize,
    );
  }

  /// Por defecto: los [defaultShelfSize] patos con mejor nota. La lista de más
  /// vendidos con ventas reales se precarga desde el panel y la curuye el admin.
  static Future<List<Product>> _defaultMasVendidos(Session session) {
    return Product.db.find(
      session,
      where: (t) => t.published.equals(true),
      orderByList: (t) => [t.ratingScore.desc()],
      limit: defaultShelfSize,
    );
  }

  /// Noticias visibles: las curadas por el admin en su orden y, detrás, las no
  /// curadas por fecha. Si ninguna está curada se muestran solo las
  /// [defaultNewsSize] más recientes.
  ///
  /// La colocación de las noticias sin [NewsArticle.position] se resuelve en
  /// Dart (al final, por fecha) para no depender de cómo cada base de datos
  /// ordena los nulos.
  static Future<List<NewsArticle>> _news(Session session) async {
    final visible = await NewsArticle.db.find(
      session,
      where: (t) => t.published.equals(true),
      orderByList: (t) => [t.position.asc(), t.date.desc()],
    );
    visible.sort(compareNewsForHome);

    if (visible.any((article) => article.position != null)) return visible;
    return visible.take(defaultNewsSize).toList(growable: false);
  }
}

/// Orden de las noticias en la home: primero las curadas por posición, y a
/// continuación las no curadas por fecha descendente.
///
/// Se expone aparte para poder testearlo sin base de datos.
int compareNewsForHome(NewsArticle a, NewsArticle b) {
  final aPosition = a.position;
  final bPosition = b.position;
  if ((aPosition == null) != (bPosition == null)) {
    return aPosition == null ? 1 : -1;
  }
  if (aPosition != null && bPosition != null) {
    final byPosition = aPosition.compareTo(bPosition);
    if (byPosition != 0) return byPosition;
  }
  return b.date.compareTo(a.date);
}
