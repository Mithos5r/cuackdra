import 'package:cuackdra_server/src/auth/initialize_cuack_auth.dart';
import 'package:cuackdra_server/src/generated/protocol.dart' as proto;
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod(
    'Given a seeded postgres database with cart & orders',
    (sessionBuilder, endpoints) {
      setUpAll(() {
        initializeCuackAuthServices(Serverpod.instance);
      });

      setUp(() async {
        await endpoints.admin.seed(sessionBuilder);
      });

      Future<TestSessionBuilder> authenticatedSession() async {
        final setupSession = sessionBuilder.build();
        final user = await const AuthUsers().create(setupSession);
        return sessionBuilder.copyWith(
          authentication: AuthenticationOverride.authenticationInfo(
            user.id.toString(),
            const {},
          ),
        );
      }

      group('cart', () {
        test('cart endpoints require authentication', () async {
          await expectLater(
            endpoints.cart.getCart(sessionBuilder),
            throwsA(anything),
          );
          await expectLater(
            endpoints.cart.addItem(
              sessionBuilder,
              productId: 1,
              quantity: 1,
            ),
            throwsA(anything),
          );
        });

        test('addItem computes totals and increments existing lines', () async {
          final session = await authenticatedSession();

          final first = await endpoints.cart.addItem(
            session,
            productId: 1,
            quantity: 2,
          );
          expect(first.itemCount, 2);
          expect(first.totalCents, 2998);
          expect(first.items, hasLength(1));
          expect(first.items.single.product!.priceCents, 1499);
          expect(first.items.single.quantity, 2);
          expect(first.items.single.lineTotalCents, 2998);

          final second = await endpoints.cart.addItem(
            session,
            productId: 1,
            quantity: 3,
          );
          expect(second.itemCount, 5);
          expect(second.totalCents, 7495);
          expect(second.items.single.quantity, 5);
          expect(second.items.single.lineTotalCents, 7495);
        });

        test('updateQuantity changes quantity and removes on zero', () async {
          final session = await authenticatedSession();
          await endpoints.cart.addItem(session, productId: 1, quantity: 1);
          await endpoints.cart.addItem(session, productId: 5, quantity: 1);

          final cart = await endpoints.cart.getCart(session);
          final item1 =
              cart.items.firstWhere((i) => i.product!.id == 1);
          final item2 =
              cart.items.firstWhere((i) => i.product!.id == 5);

          final changed = await endpoints.cart.updateQuantity(
            session,
            cartItemId: item1.cartItemId,
            quantity: 4,
          );
          expect(changed.itemCount, 5);
          final changedLine =
              changed.items.firstWhere((i) => i.product!.id == 1);
          expect(changedLine.quantity, 4);
          expect(changedLine.lineTotalCents, 5996);

          final removed = await endpoints.cart.updateQuantity(
            session,
            cartItemId: item2.cartItemId,
            quantity: 0,
          );
          expect(removed.itemCount, 4);
          expect(removed.items.every((i) => i.product!.id != 5), isTrue);
        });

        test('removeItem and clear empty the cart', () async {
          final session = await authenticatedSession();
          await endpoints.cart.addItem(session, productId: 1, quantity: 1);
          final cart = await endpoints.cart.addItem(
            session,
            productId: 7,
            quantity: 1,
          );

          final removed = await endpoints.cart.removeItem(
            session,
            cart.items.last.cartItemId,
          );
          expect(removed.itemCount, 1);

          final cleared = await endpoints.cart.clear(session);
          expect(cleared.itemCount, 0);
          expect(cleared.totalCents, 0);
          expect(cleared.items, isEmpty);
        });

        test('rejects non-positive quantities and unknown line items',
            () async {
          final session = await authenticatedSession();
          await expectLater(
            endpoints.cart.addItem(session, productId: 1, quantity: 0),
            throwsA(anything),
          );
          await expectLater(
            endpoints.cart.updateQuantity(
              session,
              cartItemId: 999999,
              quantity: 2,
            ),
            throwsA(anything),
          );
          await expectLater(
            endpoints.cart.removeItem(session, 999999),
            throwsA(anything),
          );
        });
      });

      group('orders', () {
        test('order.create on empty cart throws', () async {
          final session = await authenticatedSession();
          await expectLater(
            endpoints.order.create(session),
            throwsA(anything),
          );
        });

        test('order.create snapshots cart, empties it and credits cuacks',
            () async {
          final session = await authenticatedSession();

          // Product 1 (1499, 22) x2 and Product 7 (1400, 21) x1.
          await endpoints.cart.addItem(session, productId: 1, quantity: 2);
          await endpoints.cart.addItem(session, productId: 7, quantity: 1);

          final detail = await endpoints.order.create(session);
          expect(detail.order.status, proto.OrderStatus.preparing);
          expect(detail.order.totalCents, 2998 + 1400);
          expect(detail.order.itemCount, 3);
          expect(detail.order.label, startsWith('ORD-'));
          expect(detail.items, hasLength(2));

          final byProduct = {for (final it in detail.items) it.productId: it};
          expect(byProduct[1]!.quantity, 2);
          expect(byProduct[1]!.unitPriceCents, 1499);
          expect(byProduct[1]!.cuackPointsEarned, 44);
          expect(byProduct[7]!.quantity, 1);
          expect(byProduct[7]!.unitPriceCents, 1400);
          expect(byProduct[7]!.cuackPointsEarned, 21);
          expect(detail.cuacksEarned, 65);

          // The cart is emptied by the transaction.
          final cart = await endpoints.cart.getCart(session);
          expect(cart.itemCount, 0);

          // Profile reflects the new order and its cuacks.
          final profile = await endpoints.profile.get(session);
          expect(profile.user.ordersMade, 1);
          expect(profile.user.cuacksClub, 65);
          expect(profile.activeOrderCount, 1);

          // get returns the created order with its items.
          final fetched = await endpoints.order.get(session, detail.order.id);
          expect(fetched!.order.id, detail.order.id);
          expect(fetched.items, hasLength(2));
          expect(fetched.cuacksEarned, 65);
        });

        test('order.get isolates users and returns null for unknown', () async {
          final sessionA = await authenticatedSession();
          await endpoints.cart.addItem(sessionA, productId: 5, quantity: 1);
          final detail = await endpoints.order.create(sessionA);

          final sessionB = await authenticatedSession();
          expect(await endpoints.order.get(sessionB, detail.order.id), isNull);

          expect(await endpoints.order.get(sessionA, 999999), isNull);
        });

        test('order.list paginates newest-first and filters by status',
            () async {
          final session = await authenticatedSession();
          await endpoints.cart.addItem(session, productId: 1, quantity: 1);
          final first = await endpoints.order.create(session);
          await endpoints.cart.addItem(session, productId: 1, quantity: 1);
          final second = await endpoints.order.create(session);

          final page = await endpoints.order.list(
            session,
            page: 0,
            pageSize: 10,
          );
          expect(page.totalCount, 2);
          expect(page.items, hasLength(2));
          expect(page.items.first.id, second.order.id);
          expect(page.items.last.id, first.order.id);
          expect(page.items.first.status, proto.OrderStatus.preparing);

          final delivered = await endpoints.order.list(
            session,
            status: proto.OrderStatus.delivered,
            page: 0,
            pageSize: 10,
          );
          expect(delivered.totalCount, 0);

          // A delivered order appears only with the delivered filter.
          final s = session.build();
          final user = await proto.ServerUser.db.findFirstRow(
            s,
            where: (t) => t.authUserId.equals(s.authenticated!.authUserId),
          );
          expect(user, isNotNull);
          final inserted = await proto.Order.db.insertRow(
            s,
            proto.Order(
              serverUserId: user!.id!,
              status: proto.OrderStatus.delivered,
              totalCents: 500,
              createdAt: DateTime.now().add(const Duration(seconds: 1)),
            ),
          );

          final deliveredNow = await endpoints.order.list(
            session,
            status: proto.OrderStatus.delivered,
            page: 0,
            pageSize: 10,
          );
          expect(deliveredNow.totalCount, 1);
          expect(deliveredNow.items.single.id, inserted.id);

          final all = await endpoints.order.list(
            session,
            page: 0,
            pageSize: 10,
          );
          expect(all.totalCount, 3);
          expect(
            all.items.first.id,
            inserted.id,
            reason: 'the delivered order is the newest',
          );
        });

        test('profile reflects live cart counters', () async {
          final session = await authenticatedSession();

          var profile = await endpoints.profile.get(session);
          expect(profile.cartItemCount, 0);
          expect(profile.activeOrderCount, 0);

          await endpoints.cart.addItem(session, productId: 1, quantity: 3);
          await endpoints.cart.addItem(session, productId: 5, quantity: 1);

          profile = await endpoints.profile.get(session);
          expect(profile.cartItemCount, 2);

          await endpoints.cart.clear(session);
          profile = await endpoints.profile.get(session);
          expect(profile.cartItemCount, 0);
        });
      });
    },
  );
}