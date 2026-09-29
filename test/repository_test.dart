import 'package:flutter_test/flutter_test.dart';
import 'package:cuackdra_ecommerce/data/repositories/mock_repository.dart';
import 'package:cuackdra_ecommerce/domain/session_required_exception.dart';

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

    test('home expone la lista curada de favoritos', () async {
      final repo = MockAppRepository();
      final home = await repo.getHomeContent();
      expect(home.favoritos, isNotEmpty);
      // La lista curada es propia: no es una copia de los más vendidos.
      expect(
        home.favoritos.map((p) => p.id).toSet(),
        isNot(home.masVendidos.map((p) => p.id).toSet()),
      );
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

    test('cartView refleja líneas, totales y cuacks', () async {
      final repo = MockAppRepository();
      await repo.signInAsGuest();
      final cart = await repo.getCartView();
      expect(cart.items, hasLength(2));
      expect(cart.itemCount, 2);
      expect(cart.totalCents, greaterThan(0));
      expect(cart.totalCuackPoints, greaterThan(0));
      final line = cart.items.first;
      expect(line.lineTotalCents, line.product.price * line.quantity * 100);
    });

    test(
      'updateCartItemQuantity cambia cantidad y actualiza el carrito',
      () async {
        final repo = MockAppRepository();
        await repo.signInAsGuest();
        final before = await repo.getCartView();
        final firstLine = before.items.first;
        await repo.updateCartItemQuantity(firstLine.cartItemId, 4);
        final after = await repo.getCartView();
        final updated = after.items.firstWhere(
          (item) => item.cartItemId == firstLine.cartItemId,
        );
        expect(updated.quantity, 4);
        expect(after.itemCount, before.itemCount + 3);

        await repo.updateCartItemQuantity(firstLine.cartItemId, 0);
        final removed = await repo.getCartView();
        expect(
          removed.items.any((item) => item.cartItemId == firstLine.cartItemId),
          isFalse,
        );
      },
    );

    test('removeCartItem y clearCart vacían el carrito', () async {
      final repo = MockAppRepository();
      await repo.signInAsGuest();
      final cart = await repo.getCartView();
      await repo.removeCartItem(cart.items.first.cartItemId);
      expect((await repo.getCartView()).items, hasLength(1));
      await repo.clearCart();
      expect((await repo.getCartView()).items, isEmpty);
      expect(await repo.getCartItemCount(), 0);
    });

    test('getOrderList pagina y filtra por estado', () async {
      final repo = MockAppRepository();
      expect(await repo.getOrderList(), isEmpty);

      await repo.signInAsGuest();
      final all = await repo.getOrderList(pageSize: 100);
      expect(all, hasLength(4));
      final inTransit = await repo.getOrderList(status: 'in_transit');
      expect(inTransit.every((o) => o.status == 'in_transit'), isTrue);
      final page = await repo.getOrderList(page: 1, pageSize: 2);
      expect(page, hasLength(2));
      expect(page.first.id, isNot(all.first.id));
      final delivered = await repo.getOrderList(status: 'delivered');
      expect(delivered.every((o) => o.status == 'delivered'), isTrue);
    });

    test('getOrderDetail devuelve líneas coherentes o null', () async {
      final repo = MockAppRepository();
      expect(await repo.getOrderDetail(8821), isNull);

      await repo.signInAsGuest();
      final detail = await repo.getOrderDetail(8821);
      expect(detail, isNotNull);
      expect(detail!.order.id, 8821);
      expect(detail.order.label, 'CQ-8821');
      expect(detail.items, isNotEmpty);
      expect(detail.order.totalCents, greaterThan(0));
      expect(detail.order.cuacksEarned, greaterThan(0));
      expect(detail.cuacksEarned, detail.order.cuacksEarned);
      for (final item in detail.items) {
        expect(item.unitPriceCents, (item.product!.price * 100).round());
        expect(item.lineTotal, closeTo(item.unitPrice * item.quantity, 0.001));
      }
      expect(await repo.getOrderDetail(9999), isNull);
    });

    test(
      'placeOrder crea el pedido, guarda dirección y vacía el carrito',
      () async {
        final repo = MockAppRepository();
        await expectLater(
          repo.placeOrder(
            receiverName: 'Lucas',
            address: 'R. S. Peña 2023 9º',
            postalCode: '8000',
            city: 'Neuquén',
            phone: '2995051234',
            paymentMethod: 'transfer',
          ),
          throwsA(isA<SessionRequiredException>()),
        );

        await repo.signInAsGuest();
        final before = await repo.getCartView();
        final detail = await repo.placeOrder(
          receiverName: 'Lucas',
          address: 'R. S. Peña 2023 9º',
          postalCode: '8000',
          city: 'Neuquén',
          phone: '2995051234',
          paymentMethod: 'transfer',
          billingSameAsShipping: false,
          billingName: 'Cuackdra S.R.L.',
          billingTaxId: '30-12345678-9',
          billingPostalCode: '8000',
          billingAddress: 'Mitre 100, Neuquén',
        );

        expect(detail.order.label, 'CQ-${detail.order.id}');
        expect(detail.order.status, 'preparing');
        expect(detail.order.receiverName, 'Lucas');
        expect(detail.order.shippingCity, 'Neuquén');
        expect(detail.order.paymentMethod, 'transfer');
        expect(detail.shippingInfo, isNotNull);
        final shipping = detail.shippingInfo!;
        expect(shipping.address, 'R. S. Peña 2023 9º');
        expect(shipping.postalCode, '8000');
        expect(shipping.phone, '2995051234');
        expect(shipping.billingSameAsShipping, isFalse);
        expect(shipping.billingTaxId, '30-12345678-9');
        expect(shipping.billingAddress, 'Mitre 100, Neuquén');

        expect((await repo.getCartView()).items, isEmpty);
        expect((await repo.getCartItemCount()), 0);
        final persisted = await repo.getOrderDetail(detail.order.id);
        expect(persisted?.order.label, 'CQ-${detail.order.id}');
        expect(persisted?.shippingInfo?.receiverName, 'Lucas');
        expect(detail.order.totalCents, before.totalCents);
        expect(detail.order.itemCount, before.itemCount);
        expect(detail.cuacksEarned, before.totalCuackPoints);
      },
    );

    test('placeOrder falla con carrito vacío', () async {
      final repo = MockAppRepository();
      await repo.signInAsGuest();
      await repo.clearCart();
      await expectLater(
        repo.placeOrder(
          receiverName: 'Lucas',
          address: 'R. S. Peña 2023 9º',
          postalCode: '8000',
          city: 'Neuquén',
          phone: '2995051234',
          paymentMethod: 'card',
        ),
        throwsA(isA<StateError>()),
      );
    });

    test('getFavoriteProducts devuelve los productos marcados', () async {
      final repo = MockAppRepository();
      await repo.signInAsGuest();
      expect(await repo.getFavoriteIds(), {'5', '7'});
      final products = await repo.getFavoriteProducts();
      expect(products.map((p) => p.id).toSet(), {'5', '7'});

      final toggled = await repo.toggleFavorite('5');
      expect(toggled, isFalse);
      expect(await repo.getFavoriteIds(), {'7'});
      expect((await repo.getFavoriteProducts()).map((p) => p.id), ['7']);

      await repo.toggleFavorite('5');
      expect(await repo.getFavoriteIds(), {'5', '7'});
    });
  });
}
