import 'dart:typed_data';

import 'package:cuackdra_server/src/auth/initialize_cuack_auth.dart';
import 'package:cuackdra_server/src/generated/protocol.dart' as proto;
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  const demoEmail = 'duck@maspato.es';
  const demoPassword = 'CuackDemo!2026';

  withServerpod(
    'Given a seeded catalog and demo admin',
    rollbackDatabase: RollbackDatabase.disabled,
    (sessionBuilder, endpoints) {
      setUpAll(() {
        initializeCuackAuthServices(Serverpod.instance);
      });

      setUp(() async {
        await endpoints.admin.seed(sessionBuilder);
      });

      TestSessionBuilder adminSessionFor(AuthSuccess login) {
        return sessionBuilder.copyWith(
          authentication: AuthenticationOverride.authenticationInfo(
            login.authUserId.toString(),
            const {},
          ),
        );
      }

      Future<TestSessionBuilder> adminSession() async {
        final login = await endpoints.emailIdp.login(
          sessionBuilder,
          email: demoEmail,
          password: demoPassword,
        );
        return adminSessionFor(login);
      }

      proto.Product makeProduct({bool published = false}) {
        return proto.Product(
          name: 'Pato de Prueba F1',
          descriptionShort: 'Pato de prueba para staff',
          descriptionFull: 'Descripción completa del pato de prueba.',
          series: 'Fase 1',
          priceCents: 1299,
          ratingScore: 0.0,
          reviewCount: 0,
          cuackPoints: 100,
          imageUrl: '',
          gallery: const [],
          badges: const [],
          published: published,
        );
      }

      group('authorization', () {
        test('unauthenticated calls throw', () async {
          await expectLater(
            endpoints.staff.listProducts(
              sessionBuilder,
              page: 0,
              pageSize: 10,
              includeUnpublished: true,
            ),
            throwsA(anything),
          );
        });

        test('authenticated non-admin throws', () async {
          final setupSession = sessionBuilder.build();
          final user = await const AuthUsers().create(setupSession);
          final session = sessionBuilder.copyWith(
            authentication: AuthenticationOverride.authenticationInfo(
              user.id.toString(),
              const {},
            ),
          );

          await expectLater(
            endpoints.staff.listProducts(
              session,
              page: 0,
              pageSize: 10,
              includeUnpublished: true,
            ),
            throwsA(isA<proto.CuackServerException>()),
          );
        });

        test('demo admin is allowed', () async {
          final session = await adminSession();
          final page = await endpoints.staff.listProducts(
            session,
            page: 0,
            pageSize: 50,
            includeUnpublished: true,
          );
          expect(page.totalCount, 17);
        });
      });

      group('product CRUD', () {
        test(
          'createProduct assigns an id and listProducts with includeUnpublished sees it',
          () async {
            final session = await adminSession();

            final base = await endpoints.staff.listProducts(
              session,
              page: 0,
              pageSize: 100,
              includeUnpublished: false,
            );
            expect(base.totalCount, 17);

            final created = await endpoints.staff.createProduct(
              session,
              makeProduct(published: false),
            );
            expect(created.id, isNotNull);

            final hidden = await endpoints.staff.listProducts(
              session,
              page: 0,
              pageSize: 100,
              includeUnpublished: false,
            );
            expect(hidden.totalCount, 17);

            final all = await endpoints.staff.listProducts(
              session,
              page: 0,
              pageSize: 100,
              includeUnpublished: true,
            );
            expect(all.totalCount, 18);
            expect(all.items.map((p) => p.name), contains('Pato de Prueba F1'));
          },
        );

        test('updateProduct persists changes', () async {
          final session = await adminSession();
          final created = await endpoints.staff.createProduct(
            session,
            makeProduct(published: true),
          );

          final updated = await endpoints.staff.updateProduct(
            session,
            created.copyWith(name: 'Pato de Prueba BD', priceCents: 2199),
          );
          expect(updated.name, 'Pato de Prueba BD');
          expect(updated.priceCents, 2199);
        });

        test('deleteProduct is a soft delete', () async {
          final session = await adminSession();
          final created = await endpoints.staff.createProduct(
            session,
            makeProduct(published: true),
          );
          final id = created.id!;

          await endpoints.staff.deleteProduct(session, id);

          final all = await endpoints.staff.listProducts(
            session,
            page: 0,
            pageSize: 100,
            includeUnpublished: true,
          );
          final row = all.items.firstWhere((p) => p.id == id);
          expect(row.published, isFalse);

          final publishedOnly = await endpoints.staff.listProducts(
            session,
            page: 0,
            pageSize: 100,
            includeUnpublished: false,
          );
          expect(publishedOnly.items.where((p) => p.id == id), isEmpty);
        });
      });

      group('uploadProductImage', () {
        test('stores bytes and returns the public web URL', () async {
          final builder = await adminSession();
          final session = builder.build();
          final bytes = ByteData.sublistView(
            Uint8List.fromList(List<int>.generate(16, (i) => i)),
          );

          final url = await endpoints.staff.uploadProductImage(
            builder,
            bytes,
            'png',
          );
          final uri = Uri.parse(url);
          expect(uri.path, startsWith('/images/'));
          expect(uri.path, endsWith('.png'));
          expect(uri.hasScheme, isTrue);
          expect(uri.host, isNotEmpty);
          expect(url, isNot(contains('serverpod_cloud_storage')));

          final file = await session.storage.statFile(
            storageId: 'public',
            path: uri.path.substring(1),
          );
          expect(file.size, 16);
          expect(file.contentType, 'image/png');
          expect(file.cacheControl, contains('immutable'));
        });

        test('round-trips the bytes through the storage', () async {
          final builder = await adminSession();
          final payload = Uint8List.fromList(
            List<int>.generate(1024, (i) => i % 256),
          );

          final url = await endpoints.staff.uploadProductImage(
            builder,
            ByteData.sublistView(payload),
            'webp',
          );
          final stored = Uri.parse(url).path.substring(1);
          final read = await builder.build().storage.retrieveFile(
            storageId: 'public',
            path: stored,
          );
          expect(read.lengthInBytes, payload.length);
          expect(
            read.buffer
                .asUint8List(read.offsetInBytes, read.lengthInBytes)
                .toList(),
            payload.toList(),
          );
        });

        test('rejects unsupported extensions and empty payloads', () async {
          final session = await adminSession();

          await expectLater(
            endpoints.staff.uploadProductImage(
              session,
              ByteData.sublistView(Uint8List.fromList([1, 2])),
              'exe',
            ),
            throwsA(isA<proto.CuackServerException>()),
          );
          await expectLater(
            endpoints.staff.uploadProductImage(
              session,
              ByteData(0),
              'png',
            ),
            throwsA(isA<proto.CuackServerException>()),
          );
        });
      });

      group('orders', () {
        test(
          'listOrdersAdmin returns every order, filterable by status',
          () async {
            final session = await adminSession();

            final all = await endpoints.staff.listOrdersAdmin(
              session,
              page: 0,
              pageSize: 100,
            );
            expect(all.items.length, greaterThanOrEqualTo(2));

            final active = await endpoints.staff.listOrdersAdmin(
              session,
              page: 0,
              pageSize: 100,
              status: proto.OrderStatus.preparing,
            );
            expect(
              active.items.every(
                (o) => o.status == proto.OrderStatus.preparing,
              ),
              isTrue,
            );
          },
        );

        test('listOrdersAdmin paginates and reports the real total', () async {
          final session = await adminSession();

          final first = await endpoints.staff.listOrdersAdmin(
            session,
            page: 0,
            pageSize: 1,
          );
          expect(first.items, hasLength(1));
          expect(first.totalCount, greaterThanOrEqualTo(2));
          expect(first.hasMore, isTrue);

          final second = await endpoints.staff.listOrdersAdmin(
            session,
            page: 1,
            pageSize: 1,
          );
          expect(second.items, hasLength(1));
          expect(second.totalCount, first.totalCount);
          expect(second.items.first.id, isNot(first.items.first.id));

          final beyond = await endpoints.staff.listOrdersAdmin(
            session,
            page: 50,
            pageSize: 1,
          );
          expect(beyond.items, isEmpty);
          expect(beyond.totalCount, first.totalCount);
          expect(beyond.hasMore, isFalse);
        });

        test('setOrderStatus updates the order', () async {
          final session = await adminSession();
          final all = await endpoints.staff.listOrdersAdmin(
            session,
            page: 0,
            pageSize: 100,
          );
          final orderId = all.items.first.id;

          await endpoints.staff.setOrderStatus(
            session,
            orderId,
            proto.OrderStatus.in_transit,
          );

          final after = await endpoints.staff.listOrdersAdmin(
            session,
            page: 0,
            pageSize: 100,
            status: proto.OrderStatus.in_transit,
          );
          expect(after.items.map((o) => o.id), contains(orderId));
        });

        test('getOrderDetailAdmin returns items with product include', () async {
          final session = await adminSession();
          final all = await endpoints.staff.listOrdersAdmin(
            session,
            page: 0,
            pageSize: 100,
          );
          final orderId = all.items.first.id;

          final detail = await endpoints.staff.getOrderDetailAdmin(
            session,
            orderId,
          );
          expect(detail, isNotNull);
          expect(detail!.order.id, orderId);
          expect(detail.items, isNotEmpty);
          expect(detail.order.itemCount, greaterThan(0));
          // Las plantillas del seed usan el pato #1; el include trae el nombre.
          expect(detail.items.first.product?.name, isNotEmpty);
        });

        test('getOrderDetailAdmin returns null for unknown orders', () async {
          final session = await adminSession();
          final detail = await endpoints.staff.getOrderDetailAdmin(
            session,
            999999,
          );
          expect(detail, isNull);
        });
      });

      group('categories', () {
        test('listCategories returns the seeded categories', () async {
          final session = await adminSession();
          final categories = await endpoints.staff.listCategories(session);
          expect(categories.length, greaterThanOrEqualTo(5));
          expect(categories.map((c) => c.name), contains('Clásicos'));
          expect(
            categories.every((c) => c.slug.isNotEmpty && c.name.isNotEmpty),
            isTrue,
          );
        });
      });
    },
  );
}
