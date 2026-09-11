import 'package:flutter_test/flutter_test.dart';
import 'package:cuackdra_ecommerce/data/repositories/mock_repository.dart';

void main() {
  group('MockAppRepository', () {
    test('home expone catálogo y cuackticias', () async {
      final repo = MockAppRepository();
      final home = await repo.getHomeContent();
      expect(home.novedades, isNotEmpty);
      expect(home.masVendidos, isNotEmpty);
      expect(home.cuackticias.length, 3);
      expect(home.novedades.first.price, greaterThan(0));
    });

    test('search filtra por query y categoría', () async {
      final repo = MockAppRepository();
      final byText = await repo.search(query: 'debugger');
      expect(byText.results, hasLength(1));
      expect(byText.results.first.name, contains('Debugger'));

      final byFilter = await repo.search(query: '', categoryId: 'oro');
      expect(byFilter.results.single.id, '18');
    });

    test('productDetail devuelve null para ids inexistentes', () async {
      final repo = MockAppRepository();
      expect(await repo.getProductDetail('1'), isNotNull);
      expect(await repo.getProductDetail('-1'), isNull);
    });

    test('favoritos se añaden, listan y eliminan', () async {
      final repo = MockAppRepository();
      expect(await repo.getFavoriteIds(), isEmpty);
      await repo.addFavorite('5');
      expect(await repo.getFavoriteIds(), {'5'});
      await repo.removeFavorite('5');
      expect(await repo.getFavoriteIds(), isEmpty);
    });

    test('sesión guest emite cambios y refleja favoritos/carrito', () async {
      final repo = MockAppRepository();
      final events = <bool>[];
      final sub = repo.authStateChanges.listen(events.add);
      addTearDown(sub.cancel);

      expect(repo.isAuthenticated, isFalse);
      final guest = await repo.getProfile();
      expect(guest.cartItems, 0);
      expect(guest.wishlistCount, 0);

      await repo.signInAsGuest();
      expect(repo.isAuthenticated, isTrue);
      final socios = await repo.getProfile();
      expect(socios.cartItems, 2);
      expect(socios.wishlistCount, 2);
      expect(socios.user.name, isNot('Invitado'));

      await repo.signOut();
      expect(repo.isAuthenticated, isFalse);
      final signedOut = await repo.getProfile();
      expect(signedOut.cartItems, 0);
      expect(signedOut.wishlistCount, 0);

      expect(events, [true, false]);
    });

    test('addToCart incrementa el contador', () async {
      final repo = MockAppRepository();
      await repo.signInAsGuest();
      expect(await repo.getCartItemCount(), 2);
      await repo.addToCart('1', 3);
      expect(await repo.getCartItemCount(), 5);
    });
  });
}