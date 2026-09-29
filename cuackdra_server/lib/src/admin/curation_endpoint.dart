import 'package:serverpod/serverpod.dart' hide Order;

import '../generated/protocol.dart';
import '../home/curated_shelf_query.dart';
import '../home/curated_shelf_slugs.dart';
import '../shared/admin_guard.dart';
import '../shared/store_channels.dart';

/// Curaduría de la home desde el panel de administración.
///
/// Gestiona las tres listas de productos ([CuratedShelfSlugs]) y las cuackticias:
/// qué patos salen, en qué orden y qué noticias se ven. Cuando una lista queda
/// sin curationado el feed público sirve su lista por defecto, así que vaciar una
/// lista no deja la home vacía.
///
/// Todas las métodos requieren sesión iniciada y perfil en la allowlist de
/// admins (ver [requireAdmin]).
class CurationEndpoint extends Endpoint {
  /// Ids de producto de la lista [slug] en el orden mostrado en la home.
  /// Incluye patos despublicados para que el panel no pierda la curationado.
  Future<List<int>> listShelf(
    Session session,
    String slug, {
    bool? includeUnpublished,
  }) async {
    await requireAdmin(session);
    if (!CuratedShelfSlugs.isKnown(slug)) {
      throw CuackServerException(code: 'unknownShelf');
    }
    if (includeUnpublished ?? true) {
      return CuratedShelfQuery.productIds(session, slug);
    }
    return [
      for (final product in await CuratedShelfQuery.products(session, slug))
        if (product.id != null) product.id!,
    ];
  }

  /// Reemplaza por completo la lista [slug] con [productIds], en ese orden: la
  /// posición de cada pato es su índice en la lista. Los ids repetidos se
  /// ignoran y los que no existen en el catálogo lanzan `unknownProduct`.
  Future<void> setShelf(
    Session session,
    String slug,
    List<int> productIds,
  ) async {
    await requireAdmin(session);
    if (!CuratedShelfSlugs.isKnown(slug)) {
      throw CuackServerException(code: 'unknownShelf');
    }

    final uniqueIds = <int>[];
    final seen = <int>{};
    for (final id in productIds) {
      if (seen.add(id)) uniqueIds.add(id);
    }

    if (uniqueIds.isNotEmpty) {
      final known = await Product.db.find(
        session,
        where: (t) => t.id.inSet(uniqueIds.toSet()),
      );
      final knownIds = {for (final product in known) product.id};
      if (knownIds.length != uniqueIds.length) {
        throw CuackServerException(code: 'unknownProduct');
      }
    }

    final shelfId = await _ensureShelf(session, slug);
    await session.db.transaction((tx) async {
      await CuratedShelfItem.db.deleteWhere(
        session,
        where: (t) => t.shelfId.equals(shelfId),
        noReturn: true,
        transaction: tx,
      );
      for (var position = 0; position < uniqueIds.length; position++) {
        await CuratedShelfItem.db.insertRow(
          session,
          CuratedShelfItem(
            shelfId: shelfId,
            productId: uniqueIds[position],
            position: position,
          ),
          transaction: tx,
        );
      }
    });
    await _notifyHomeContentChanged(session);
  }

  /// Productos con más unidades vendidas (suma de `order_item.quantity` de los
  /// pedidos no cancelados), de más a menos vendidos. Es la precarga que usa el
  /// panel para la lista de más vendidos; con datos de prueba se puede repetir
  /// cuando se creen pedidos nuevos.
  Future<List<TopSeller>> topSellers(
    Session session, {
    int? limit,
  }) async {
    await requireAdmin(session);
    final max = limit ?? 8;
    if (max < 1 || max > 100) {
      throw CuackServerException(code: 'invalidLimit');
    }

    final rows = await session.db.unsafeQuery(
      '''
      SELECT oi."productId" AS product_id, SUM(oi.quantity)::bigint AS units
      FROM order_item oi
      JOIN "order" o ON o.id = oi."orderId"
      WHERE o.status != @cancelled
      GROUP BY oi."productId"
      HAVING SUM(oi.quantity) > 0
      ORDER BY units DESC, product_id ASC
      LIMIT @limit
      ''',
      parameters: QueryParameters.named({
        'cancelled': OrderStatus.cancelled.name,
        'limit': max,
      }),
    );

    final unitsByProduct = <int, int>{};
    for (final row in rows) {
      final productId = row[0] as int?;
      final units = row[1] as int?;
      if (productId == null || units == null) continue;
      unitsByProduct[productId] = units;
    }
    if (unitsByProduct.isEmpty) return const [];

    final products = await Product.db.find(
      session,
      where: (t) => t.id.inSet(unitsByProduct.keys.toSet()),
    );
    return [
      for (final product in products)
        if (product.id != null)
          TopSeller(product: product, units: unitsByProduct[product.id!]!),
    ]..sort((a, b) {
      final byUnits = b.units.compareTo(a.units);
      if (byUnits != 0) return byUnits;
      return a.product.id!.compareTo(b.product.id!);
    });
  }

  /// Todas las noticias; por defecto incluye las ocultas para que el panel las
  /// pueda volver a mostrar.
  Future<List<NewsArticle>> listNews(
    Session session, {
    bool? includeHidden,
  }) async {
    await requireAdmin(session);
    if (includeHidden ?? true) {
      return NewsArticle.db.find(
        session,
        orderByList: (t) => [t.position.asc(), t.date.desc()],
      );
    }
    return NewsArticle.db.find(
      session,
      where: (t) => t.published.equals(true),
      orderByList: (t) => [t.position.asc(), t.date.desc()],
    );
  }

  /// Crea una noticia. [article] se guarda con `id = null` para que el
  /// servidor asigne el siguiente id.
  Future<NewsArticle> createNews(Session session, NewsArticle article) async {
    await requireAdmin(session);
    final created = await NewsArticle.db.insertRow(
      session,
      article.copyWith(id: null),
    );
    await _notifyHomeContentChanged(session);
    return created;
  }

  /// Actualiza una noticia existente por su [NewsArticle.id].
  Future<NewsArticle> updateNews(Session session, NewsArticle article) async {
    await requireAdmin(session);
    final id = article.id;
    if (id == null) {
      throw CuackServerException(code: 'newsNotFound');
    }
    final existing = await NewsArticle.db.findById(session, id);
    if (existing == null) {
      throw CuackServerException(code: 'newsNotFound');
    }
    final updated = await NewsArticle.db.updateRow(session, article);
    await _notifyHomeContentChanged(session);
    return updated;
  }

  /// Borra una noticia por su id.
  Future<void> deleteNews(Session session, int id) async {
    await requireAdmin(session);
    await NewsArticle.db.deleteWhere(
      session,
      where: (t) => t.id.equals(id),
      noReturn: true,
    );
    await _notifyHomeContentChanged(session);
  }

  /// Fija el orden de las noticias visibles: la posición de cada noticia es su
  /// índice en [ids]. Las noticias visibles que no estén en [ids] se dejan al
  /// final (por fecha) sin perder su flag de visibilidad.
  Future<void> setNewsOrder(Session session, List<int> ids) async {
    await requireAdmin(session);

    final uniqueIds = <int>[];
    final seen = <int>{};
    for (final id in ids) {
      if (seen.add(id)) uniqueIds.add(id);
    }
    if (uniqueIds.isNotEmpty) {
      final known = await NewsArticle.db.find(
        session,
        where: (t) => t.id.inSet(uniqueIds.toSet()),
      );
      if (known.length != uniqueIds.length) {
        throw CuackServerException(code: 'newsNotFound');
      }
    }

    await session.db.transaction((tx) async {
      // Se reparten posiciones nuevas a todo lo visible para que el orden sea
      // contiguo y no dependa de huecos del histórico.
      final visible = await NewsArticle.db.find(
        session,
        where: (t) => t.published.equals(true),
        transaction: tx,
      );
      final nextPosition = <int, int>{
        for (var i = 0; i < uniqueIds.length; i++) uniqueIds[i]: i,
      };
      var tail = uniqueIds.length;
      for (final article in visible) {
        final id = article.id;
        if (id == null) continue;
        final position = nextPosition[id] ?? tail++;
        await NewsArticle.db.updateRow(
          session,
          article.copyWith(position: position),
          transaction: tx,
        );
      }
    });
    await _notifyHomeContentChanged(session);
  }

  /// Muestra u oculta una noticia sin tocar su posición.
  Future<void> setNewsVisibility(
    Session session,
    int id, {
    required bool visible,
  }) async {
    await requireAdmin(session);
    final existing = await NewsArticle.db.findById(session, id);
    if (existing == null) {
      throw CuackServerException(code: 'newsNotFound');
    }
    await NewsArticle.db.updateRow(
      session,
      existing.copyWith(published: visible),
    );
    await _notifyHomeContentChanged(session);
  }

  /// Devuelve el id de la lista [slug], creándola si la semilla no la dejó.
  Future<int> _ensureShelf(Session session, String slug) async {
    final existing = await CuratedShelf.db.findFirstRow(
      session,
      where: (t) => t.slug.equals(slug),
    );
    if (existing != null && existing.id != null) return existing.id!;
    return (await CuratedShelf.db.insertRow(
      session,
      CuratedShelf(slug: slug),
    )).id!;
  }

  /// Avisa a la home (público) y al panel (staff) de que la curaduría cambió.
  Future<void> _notifyHomeContentChanged(Session session) async {
    final update = StoreUpdate(kind: StoreUpdateKind.homeContentChanged);
    await session.messages.postMessage(StoreChannels.catalog, update);
    await session.messages.postMessage(StoreChannels.staff, update);
  }
}
