import 'package:cuackdra_client/cuackdra_client.dart' as cuackdra;
import 'package:cuackdra_ecommerce/data/repositories/remote/remote_repository.dart';
import 'package:cuackdra_ecommerce/domain/store_event.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('storeUpdateToEvent (client → dominio)', () {
    test('catalogChanged conserva productId', () {
      final event = storeUpdateToEvent(
        cuackdra.StoreUpdate(
          kind: cuackdra.StoreUpdateKind.catalogChanged,
          productId: '12',
        ),
      );
      expect(event.kind, StoreEventKind.catalogChanged);
      expect(event.productId, '12');
      expect(event.orderId, isNull);
      expect(event.favoriteProductId, isNull);
      expect(event.favoriteAdded, isNull);
    });

    test('favoriteChanged conserva contexto del toggle', () {
      final event = storeUpdateToEvent(
        cuackdra.StoreUpdate(
          kind: cuackdra.StoreUpdateKind.favoriteChanged,
          favoriteProductId: '7',
          favoriteAdded: true,
        ),
      );
      expect(event.kind, StoreEventKind.favoriteChanged);
      expect(event.favoriteProductId, '7');
      expect(event.favoriteAdded, isTrue);
    });

    test('orderCreated y orderStatusChanged conservan orderId', () {
      final created = storeUpdateToEvent(
        cuackdra.StoreUpdate(
          kind: cuackdra.StoreUpdateKind.orderCreated,
          orderId: 42,
        ),
      );
      expect(created.kind, StoreEventKind.orderCreated);
      expect(created.orderId, 42);

      final status = storeUpdateToEvent(
        cuackdra.StoreUpdate(
          kind: cuackdra.StoreUpdateKind.orderStatusChanged,
          orderId: 17,
        ),
      );
      expect(status.kind, StoreEventKind.orderStatusChanged);
      expect(status.orderId, 17);
    });

    test('homeContentChanged se traduce sin detalle de producto', () {
      final event = storeUpdateToEvent(
        cuackdra.StoreUpdate(
          kind: cuackdra.StoreUpdateKind.homeContentChanged,
        ),
      );
      expect(event.kind, StoreEventKind.homeContentChanged);
      expect(event.productId, isNull);
    });

    test('StoreUpdate con detalle parcial se traduce sin romperse', () {
      final event = storeUpdateToEvent(
        cuackdra.StoreUpdate(
          kind: cuackdra.StoreUpdateKind.catalogChanged,
        ),
      );
      expect(event.kind, StoreEventKind.catalogChanged);
      expect(event.productId, isNull);
      expect(event.orderId, isNull);
    });
  });

  group('storeUpdateTargets (dominio → invalidaciones)', () {
    test('catalogChanged invalida home y el pdp del producto implicado', () {
      expect(
        storeUpdateTargets(
          const StoreEvent(
            kind: StoreEventKind.catalogChanged,
            productId: '3',
          ),
        ),
        {StoreUpdateTarget.home, StoreUpdateTarget.pdp},
      );
    });

    test('catalogChanged sin productId solo invalida home', () {
      expect(
        storeUpdateTargets(const StoreEvent(kind: StoreEventKind.catalogChanged)),
        {StoreUpdateTarget.home},
      );
    });

    test('favoriteChanged invalida favoritos y perfil', () {
      expect(
        storeUpdateTargets(
          const StoreEvent(kind: StoreEventKind.favoriteChanged),
        ),
        {StoreUpdateTarget.favorites, StoreUpdateTarget.profile},
      );
    });

    test('homeContentChanged invalida home y favoritos', () {
      expect(
        storeUpdateTargets(
          const StoreEvent(kind: StoreEventKind.homeContentChanged),
        ),
        {StoreUpdateTarget.home, StoreUpdateTarget.favorites},
      );
    });

    test('orderCreated invalida pedidos, detalle y perfil', () {
      expect(
        storeUpdateTargets(
          const StoreEvent(kind: StoreEventKind.orderCreated, orderId: 9),
        ),
        {
          StoreUpdateTarget.orders,
          StoreUpdateTarget.orderDetail,
          StoreUpdateTarget.profile,
        },
      );
    });

    test('orderStatusChanged sin orderId no invalida el detalle', () {
      expect(
        storeUpdateTargets(
          const StoreEvent(kind: StoreEventKind.orderStatusChanged),
        ),
        {StoreUpdateTarget.orders, StoreUpdateTarget.profile},
      );
    });
  });
}