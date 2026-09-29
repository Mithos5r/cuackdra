import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Paginated access to the product catalog.
class CatalogEndpoint extends Endpoint {
  /// Returns a page of published products, optionally filtered by category
  /// slug and sorted by [sort] (`rating`, `priceAsc`, `priceDesc`; default
  /// `newest`).
  Future<ProductPage> listProducts(
    Session session, {
    required int page,
    required int pageSize,
    String? categoryId,
    String? sort,
  }) async {
    if (page < 0 || pageSize <= 0 || pageSize > 100) {
      throw CuackServerException(code: 'invalidPagination');
    }

    WhereExpressionBuilder<ProductTable> where = (t) =>
        t.published.equals(true);
    if (categoryId != null && categoryId.isNotEmpty) {
      final category = await Category.db.findFirstRow(
        session,
        where: (t) => t.slug.equals(categoryId),
      );
      if (category == null) {
        where = (t) => t.published.equals(false);
      } else {
        final categoryIdValue = category.id!;
        where = (t) =>
            t.published.equals(true) & t.categoryId.equals(categoryIdValue);
      }
    }

    final items = await Product.db.find(
      session,
      where: where,
      orderByList: _orderBy(sort),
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

  /// Returns the PDP payload for a published product, or `null` if it does
  /// not exist.
  Future<ProductDetail?> getProduct(Session session, int id) async {
    final product = await Product.db.findById(session, id);
    if (product == null || !product.published) return null;

    final features = await ProductFeature.db.find(
      session,
      where: (t) => t.productId.equals(id),
    );
    final specs = await ProductSpec.db.find(
      session,
      where: (t) => t.productId.equals(id),
    );
    final careRows = await CareTip.db.find(
      session,
      where: (t) => t.productId.equals(id),
    );
    final reviews = await Review.db.find(
      session,
      where: (t) => t.productId.equals(id),
      orderByList: (t) => [t.id.asc()],
    );

    return ProductDetail(
      product: product,
      features: features,
      specs: specs,
      careTips: [for (final care in careRows) care.tip],
      reviews: reviews,
    );
  }
}

OrderByListBuilder<ProductTable> _orderBy(String? sort) {
  switch (sort) {
    case 'rating':
      return (t) => [t.ratingScore.desc()];
    case 'priceAsc':
      return (t) => [t.priceCents.asc()];
    case 'priceDesc':
      return (t) => [t.priceCents.desc()];
    default:
      return (t) => [t.id.desc()];
  }
}
