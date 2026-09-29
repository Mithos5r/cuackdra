import 'package:cuackdra_server/src/generated/protocol.dart';
import 'package:cuackdra_server/src/shared/store_channels.dart';
import 'package:test/test.dart';

void main() {
  group('StoreChannels', () {
    test('canales estables', () {
      expect(StoreChannels.catalog, 'cuack_catalog');
      expect(StoreChannels.staff, 'cuack_staff');
      expect(StoreChannels.user(42), 'cuack_user_42');
    });
  });

  group('StoreUpdateKind', () {
    test('valores del enum', () {
      expect(StoreUpdateKind.values, [
        StoreUpdateKind.catalogChanged,
        StoreUpdateKind.orderCreated,
        StoreUpdateKind.orderStatusChanged,
        StoreUpdateKind.favoriteChanged,
        StoreUpdateKind.homeContentChanged,
      ]);
    });
  });

  group('StoreUpdate spy', () {
    test('serializa catálogo', () async {
      final update = StoreUpdate(
        kind: StoreUpdateKind.catalogChanged,
        productId: 'p1',
      );
      expect(update.kind, StoreUpdateKind.catalogChanged);
      expect(update.productId, 'p1');
      final json = (update).toJson()['kind'];
      expect(json, 'catalogChanged');
    });

    test('serializa favorite con canal de usuario', () async {
      final update = StoreUpdate(
        kind: StoreUpdateKind.favoriteChanged,
        productId: 'p1',
        favoriteProductId: 'p1',
        favoriteAdded: true,
      );
      expect(update.favoriteAdded, isTrue);
    });

    test('serializa orderStatusChanged', () async {
      final update = StoreUpdate(
        kind: StoreUpdateKind.orderStatusChanged,
        orderId: 7,
      );
      expect(update.orderId, 7);
    });
  });
}
