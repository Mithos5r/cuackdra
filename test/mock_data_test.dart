import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:cuackdra_ecommerce/data/mock_data.dart';
import 'package:cuackdra_ecommerce/domain/profile_domain.dart';
import 'package:cuackdra_ecommerce/domain/product.dart';
import 'package:cuackdra_ecommerce/presentation/commons/providers/favorites_provider.dart';

void main() {
  group('LoyaltyCardDomain', () {
    test('progress devuelve ratio correcto', () {
      const loyalty = LoyaltyCardDomain(
        cuacksAvailable: 450,
        cuacksTarget: 600,
        rewardName: 'Pato Neon Astronauta',
      );
      expect(loyalty.progress, closeTo(0.75, 0.001));
    });

    test('progress se satura en 1.0', () {
      const loyalty = LoyaltyCardDomain(
        cuacksAvailable: 900,
        cuacksTarget: 600,
        rewardName: 'Pato Neon Astronauta',
      );
      expect(loyalty.progress, 1.0);
    });

    test('progress sin objetivo devuelve 0', () {
      const loyalty = LoyaltyCardDomain(
        cuacksAvailable: 450,
        cuacksTarget: 0,
        rewardName: 'Pato Neon Astronauta',
      );
      expect(loyalty.progress, 0);
    });
  });

  group('Product', () {
    test('== y hashCode dependen del id', () {
      const a = Product(
        id: '1',
        name: 'A',
        descriptionShort: 's',
        descriptionFull: 'f',
        series: 'Serie',
        price: 1,
        rating: 5,
        reviewCount: 1,
        cuackPoints: 1,
        imageUrl: 'x',
        gallery: [],
        badges: [],
      );
      const b = Product(
        id: '1',
        name: 'B',
        descriptionShort: 's',
        descriptionFull: 'f',
        series: 'Serie',
        price: 2,
        rating: 4,
        reviewCount: 2,
        cuackPoints: 2,
        imageUrl: 'y',
        gallery: [],
        badges: [],
      );
      expect(a, b);
      expect(a.hashCode, b.hashCode);
    });
  });

  group('MockData', () {
    test('no hay ids duplicados entre catálogos', () {
      final ids = <String>[
        ...MockData.novedades.map((p) => p.id),
        ...MockData.masVendidos.map((p) => p.id),
        ...MockData.fullCatalog.map((p) => p.id),
      ];
      expect(ids.toSet().length, ids.length);
    });

    test('novedades es inmutable', () {
      expect(
        () => MockData.novedades.add(_dummyProduct('x')),
        throwsUnsupportedError,
      );
    });
  });

  group('favoriteProductIdsProvider', () {
    test('sin sesión devuelve conjunto vacío', () async {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      final ids = await container.read(favoriteProductIdsProvider.future);
      expect(ids, isEmpty);
    });

    test('toggle añade y elimina ids', () async {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      await container.read(favoriteProductIdsProvider.future);
      await container.read(favoriteProductIdsProvider.notifier).toggle('1');
      expect(container.read(favoriteProductIdsProvider).valueOrNull, {'1'});

      await container.read(favoriteProductIdsProvider.notifier).toggle('1');
      expect(container.read(favoriteProductIdsProvider).valueOrNull, isEmpty);
    });
  });
}

Product _dummyProduct(String id) => Product(
  id: id,
  name: 'Dummy',
  descriptionShort: 's',
  descriptionFull: 'f',
  series: 'Serie',
  price: 1,
  rating: 5,
  reviewCount: 1,
  cuackPoints: 1,
  imageUrl: 'x',
  gallery: [],
  badges: [],
);
