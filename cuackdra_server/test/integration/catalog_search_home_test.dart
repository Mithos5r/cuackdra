import 'package:cuackdra_server/src/auth/initialize_cuack_auth.dart';
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given seeded catalog', (sessionBuilder, endpoints) {
    setUpAll(() {
      initializeCuackAuthServices(Serverpod.instance);
    });

    setUp(() async {
      await endpoints.admin.seed(sessionBuilder);
    });

    test('seed loads the 17 published products and 3 news', () async {
      final page = await endpoints.catalog.listProducts(
        sessionBuilder,
        page: 0,
        pageSize: 100,
      );
      expect(page.totalCount, 17);
      expect(page.items.length, 17);
      expect(page.hasMore, isFalse);
      expect(page.items.every((p) => p.published), isTrue);

      final home = await endpoints.home.feed(sessionBuilder);
      expect(home.cuackticias.length, 3);
    });

    test('listProducts pages respecting pageSize and hasMore', () async {
      final page0 = await endpoints.catalog.listProducts(
        sessionBuilder,
        page: 0,
        pageSize: 8,
      );
      expect(page0.items.length, 8);
      expect(page0.totalCount, 17);
      expect(page0.hasMore, isTrue);

      final page2 = await endpoints.catalog.listProducts(
        sessionBuilder,
        page: 2,
        pageSize: 8,
      );
      expect(page2.items.length, 1);
      expect(page2.hasMore, isFalse);

      // Default sort is newest (id descending).
      expect(page0.items.first.id, 18);
      expect(page0.items.map((p) => p.id).toSet(), {
        18,
        17,
        16,
        14,
        13,
        12,
        11,
        10,
      });
    });

    test('listProducts filters by category slug', () async {
      final fantasy = await endpoints.catalog.listProducts(
        sessionBuilder,
        page: 0,
        pageSize: 50,
        categoryId: 'fantasia',
      );
      expect(fantasy.totalCount, 3);
      expect(
        fantasy.items.map((p) => p.name),
        containsAll([
          'Pato Vikingo Valhalla',
          'Pato Unicornio Mágico',
          'Pato Magia Arcoíris',
        ]),
      );

      final oro = await endpoints.catalog.listProducts(
        sessionBuilder,
        page: 0,
        pageSize: 50,
        categoryId: 'oro',
      );
      expect(oro.totalCount, 1);
      expect(oro.items.single.name, 'Pato Edición Oro');

      // Unknown category slug yields an empty page.
      final cine = await endpoints.catalog.listProducts(
        sessionBuilder,
        page: 0,
        pageSize: 50,
        categoryId: 'cine',
      );
      expect(cine.totalCount, 0);
    });

    test('listProducts sorts by rating and price', () async {
      final byRating = await endpoints.catalog.listProducts(
        sessionBuilder,
        page: 0,
        pageSize: 17,
        sort: 'rating',
      );
      expect(byRating.items.first.ratingScore, 5.0);
      expect(byRating.items.length, 17);

      final byPriceAsc = await endpoints.catalog.listProducts(
        sessionBuilder,
        page: 0,
        pageSize: 17,
        sort: 'priceAsc',
      );
      final prices = byPriceAsc.items.map((p) => p.priceCents).toList();
      expect(prices.first, 899);
      expect(prices, orderedEquals([...prices]..sort()));

      final byPriceDesc = await endpoints.catalog.listProducts(
        sessionBuilder,
        page: 0,
        pageSize: 17,
        sort: 'priceDesc',
      );
      expect(byPriceDesc.items.first.priceCents, 4999);
    });

    test('getProduct returns the PDP payload or null', () async {
      final detail = await endpoints.catalog.getProduct(sessionBuilder, 9);
      expect(detail, isNotNull);
      expect(detail!.product.name, 'Pato Rubber Duck Debugger');
      expect(detail.product.serialNumber, 42);
      expect(detail.product.totalEdition, 500);
      expect(detail.features.length, 4);
      expect(detail.specs.length, 4);
      expect(detail.careTips.length, 4);
      expect(detail.reviews.length, 3);
      expect(detail.reviews.first.comment, contains('deploy'));

      final missing = await endpoints.catalog.getProduct(sessionBuilder, 9999);
      expect(missing, isNull);
    });

    test('search mitigates by name, description and series', () async {
      final all = await endpoints.search.search(
        sessionBuilder,
        query: 'pato',
        page: 0,
        pageSize: 50,
      );
      expect(all.totalCount, 17);

      final orito = await endpoints.search.search(
        sessionBuilder,
        query: 'edición oro',
        page: 0,
        pageSize: 50,
      );
      expect(orito.items.map((p) => p.name).toList(), ['Pato Edición Oro']);

      final tech = await endpoints.search.search(
        sessionBuilder,
        query: 'teclado',
        page: 0,
        pageSize: 50,
      );
      expect(tech.totalCount, 1);
      expect(tech.items.single.name, 'Pato Rubber Duck Debugger');
    });

    test('search respects category and pagination', () async {
      final fantasy = await endpoints.search.search(
        sessionBuilder,
        query: 'pato',
        categoryId: 'fantasia',
        page: 0,
        pageSize: 50,
      );
      expect(fantasy.totalCount, 3);

      final page0 = await endpoints.search.search(
        sessionBuilder,
        query: 'pato',
        page: 0,
        pageSize: 8,
      );
      expect(page0.items.length, 8);
      expect(page0.hasMore, isTrue);

      final page2 = await endpoints.search.search(
        sessionBuilder,
        query: 'pato',
        page: 2,
        pageSize: 8,
      );
      expect(page2.items.length, 1);
      expect(page2.hasMore, isFalse);
    });

    test('home feed returns newest, top rated and news', () async {
      final feed = await endpoints.home.feed(sessionBuilder);
      expect(feed.novedades.length, 4);
      expect(
        feed.novedades.map((p) => p.id).toSet(),
        {18, 17, 16, 14},
      );

      expect(feed.masVendidos.length, 4);
      expect(feed.masVendidos.first.ratingScore, 5.0);
      for (var i = 1; i < feed.masVendidos.length; i++) {
        expect(
          feed.masVendidos[i].ratingScore,
          lessThanOrEqualTo(feed.masVendidos[i - 1].ratingScore),
        );
      }

      expect(feed.cuackticias.length, 3);
      expect(
        feed.cuackticias.first.title,
        'DuckCon 2025: La convención pato del año',
      );
    });
  });
}
