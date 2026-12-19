import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../shared/rate_limit.dart';

/// Case-insensitive, paginated product search.
class SearchEndpoint extends Endpoint {
  /// Filters published products by [query] (name, description or series) and
  /// optional category [categoryId] slug.
  Future<ProductPage> search(
    Session session, {
    required String query,
    String? categoryId,
    required int page,
    required int pageSize,
  }) async {
    await enforceRateLimit(
      session,
      source: 'search_read',
      key: rateLimitClientKey(session),
      maxAttempts: 120,
      window: const Duration(minutes: 1),
    );
    if (page < 0 || pageSize <= 0 || pageSize > 100) {
      throw CuackServerException(code: 'invalidPagination');
    }

    final q = query.trim();
    if (q.length > 100) {
      throw CuackServerException(code: 'queryTooLong');
    }
    WhereExpressionBuilder<ProductTable> where;
    if (q.isEmpty) {
      where = (t) => t.published.equals(true);
    } else {
      // Escapa los comodines de LIKE/ILIKE para que `%` o `_` busquen de forma
      // literal y no devuelvan el catálogo entero.
      final escaped = q
          .replaceAll('\\', '\\\\')
          .replaceAll('%', r'\%')
          .replaceAll('_', r'\_');
      final pattern = '%$escaped%';
      where = (t) =>
          t.published.equals(true) &
          (t.name.ilike(pattern) |
              t.descriptionShort.ilike(pattern) |
              t.descriptionFull.ilike(pattern) |
              t.series.ilike(pattern));
    }

    if (categoryId != null && categoryId.isNotEmpty && categoryId != 'todos') {
      final category = await Category.db.findFirstRow(
        session,
        where: (t) => t.slug.equals(categoryId),
      );
      if (category == null) {
        return ProductPage(
          items: const [],
          totalCount: 0,
          page: page,
          pageSize: pageSize,
          hasMore: false,
        );
      } else {
        final categoryIdValue = category.id!;
        final previousWhere = where;
        where = (t) => previousWhere(t) & t.categoryId.equals(categoryIdValue);
      }
    }

    final items = await Product.db.find(
      session,
      where: where,
      orderByList: (t) => [t.id.asc()],
      limit: pageSize,
      offset: page * pageSize,
    );
    final total = await Product.db.count(session, where: where);

    return ProductPage(
      items: items,
      totalCount: total,
      page: page,
      pageSize: pageSize,
      hasMore: (page + 1) * pageSize < total,
    );
  }
}
