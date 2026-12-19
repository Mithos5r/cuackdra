import 'dart:typed_data';

import 'package:cuackdra_server/src/auth/initialize_cuack_auth.dart';
import 'package:cuackdra_server/src/catalog/model_storage.dart';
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
        Uint8List pngBytes([int length = 16]) => Uint8List.fromList([
          0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A,
          ...List<int>.generate(length - 8, (i) => i % 256),
        ]);

        Uint8List webpBytes([int length = 1024]) => Uint8List.fromList([
          0x52, 0x49, 0x46, 0x46,
          0x00, 0x00, 0x00, 0x00,
          0x57, 0x45, 0x42, 0x50,
          ...List<int>.generate(length - 12, (i) => i % 256),
        ]);

        test('stores bytes and returns the public web URL', () async {
          final builder = await adminSession();
          final session = builder.build();
          final bytes = ByteData.sublistView(pngBytes());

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
          expect(file.cacheControl, contains('public'));
          expect(file.cacheControl, contains('max-age=86400'));
        });

        test('round-trips the bytes through the storage', () async {
          final builder = await adminSession();
          final payload = webpBytes(1024);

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

        test('rejects unsupported extensions, empty and fake payloads', () async {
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
          // Magic bytes que no coinciden con la extensión declarada.
          await expectLater(
            endpoints.staff.uploadProductImage(
              session,
              ByteData.sublistView(
                Uint8List.fromList(List<int>.generate(32, (i) => i)),
              ),
              'png',
            ),
            throwsA(
              isA<proto.CuackServerException>().having(
                (e) => e.code,
                'code',
                'invalidImage',
              ),
            ),
          );
          await expectLater(
            endpoints.staff.uploadProductImage(
              session,
              ByteData.sublistView(pngBytes()),
              'webp',
            ),
            throwsA(
              isA<proto.CuackServerException>().having(
                (e) => e.code,
                'code',
                'invalidImage',
              ),
            ),
          );
        });
      });

      group('uploadProductModel', () {
        // Header of a real .fsceneb emitted by flutter_scene 0.23.0: 'FSCB' plus
        // the version as uint32 little-endian.
        Uint8List fsceneb([int payloadLength = 16]) => Uint8List.fromList([
          0x46,
          0x53,
          0x43,
          0x42,
          0x02,
          0x00,
          0x00,
          0x00,
          ...List<int>.generate(payloadLength, (i) => i % 256),
        ]);

        Future<int> productId(TestSessionBuilder session) async {
          final page = await endpoints.staff.listProducts(
            session,
            page: 0,
            pageSize: 100,
            includeUnpublished: true,
          );
          return page.items.first.id!;
        }

        test('stores the model and points the product at it', () async {
          final builder = await adminSession();
          final id = await productId(builder);
          final payload = fsceneb(64);

          final url = await endpoints.staff.uploadProductModel(
            builder,
            ByteData.sublistView(payload),
            productId: id,
            autoRotate: false,
          );

          final uri = Uri.parse(url);
          expect(uri.path, startsWith('/models/'));
          expect(uri.path, endsWith('.$kModelFileExtension'));
          expect(url, isNot(contains('serverpod_cloud_storage')));

          final stored = await builder.build().storage.statFile(
            storageId: 'public',
            path: uri.path.substring(1),
          );
          expect(stored.size, payload.length);
          expect(stored.cacheControl, contains('immutable'));

          final product = await endpoints.staff.listProducts(
            builder,
            page: 0,
            pageSize: 100,
            includeUnpublished: true,
          );
          final updated = product.items.firstWhere((p) => p.id == id);
          expect(updated.modelUrl, uri.path.substring(1));
          expect(updated.modelBytes, payload.length);
          expect(updated.modelAutoRotate, isFalse);
        });

        test('replaces the previous model and deletes the old file', () async {
          final builder = await adminSession();
          final id = await productId(builder);

          final first = Uri.parse(
            await endpoints.staff.uploadProductModel(
              builder,
              ByteData.sublistView(fsceneb(32)),
              productId: id,
            ),
          ).path.substring(1);
          final second = Uri.parse(
            await endpoints.staff.uploadProductModel(
              builder,
              ByteData.sublistView(fsceneb(64)),
              productId: id,
            ),
          ).path.substring(1);

          expect(first, isNot(second));
          await expectLater(
            builder.build().storage.statFile(
              storageId: 'public',
              path: first,
            ),
            throwsA(isA<CloudStorageFileNotFoundException>()),
          );
          await builder.build().storage.statFile(
            storageId: 'public',
            path: second,
          );
        });

        test(
          'keeps modelAutoRotate when the upload does not change it',
          () async {
            // autoRotate nulo significa "no lo toques": poder cambiarlo sin
            // reuploadar 4 MB es justo la razon de que sea una columna y no algo
            // cocido dentro del archivo.
            final builder = await adminSession();
            final id = await productId(builder);

            await endpoints.staff.uploadProductModel(
              builder,
              ByteData.sublistView(fsceneb(32)),
              productId: id,
              autoRotate: false,
            );
            await endpoints.staff.uploadProductModel(
              builder,
              ByteData.sublistView(fsceneb(32)),
              productId: id,
            );

            final page = await endpoints.staff.listProducts(
              builder,
              page: 0,
              pageSize: 100,
              includeUnpublished: true,
            );
            expect(
              page.items.firstWhere((p) => p.id == id).modelAutoRotate,
              isFalse,
            );
          },
        );

        test('rejects bytes without the .fsceneb header', () async {
          final builder = await adminSession();
          final id = await productId(builder);

          // Un .glb (cabecera 'glTF'), un ZIP y ruido aleatorio: la extensión
          // la pone quien llama, asi que la cabecera es lo que decide.
          for (final payload in <List<int>>[
            [
              0x67,
              0x6C,
              0x54,
              0x46,
              0x02,
              0x00,
              0x00,
              0x00,
              ...List.filled(8, 0),
            ],
            [0x50, 0x4B, 0x03, 0x04, ...List.filled(8, 0)],
            List<int>.generate(32, (i) => i),
            // FSCB pero con una versión que este servidor no entiende.
            [
              0x46,
              0x53,
              0x43,
              0x42,
              0x63,
              0x00,
              0x00,
              0x00,
              ...List.filled(8, 0),
            ],
          ]) {
            await expectLater(
              endpoints.staff.uploadProductModel(
                builder,
                ByteData.sublistView(Uint8List.fromList(payload)),
                productId: id,
              ),
              throwsA(
                isA<proto.CuackServerException>().having(
                  (e) => e.code,
                  'code',
                  'modelNotFsceneb',
                ),
              ),
            );
          }
        });

        test('rejects empty, oversized and unknown products', () async {
          final builder = await adminSession();
          final id = await productId(builder);

          await expectLater(
            endpoints.staff.uploadProductModel(
              builder,
              ByteData(0),
              productId: id,
            ),
            throwsA(
              isA<proto.CuackServerException>().having(
                (e) => e.code,
                'code',
                'modelEmpty',
              ),
            ),
          );
          await expectLater(
            endpoints.staff.uploadProductModel(
              builder,
              ByteData.sublistView(fsceneb(kMaxModelUploadBytes + 1)),
              productId: id,
            ),
            throwsA(
              isA<proto.CuackServerException>().having(
                (e) => e.code,
                'code',
                'modelTooLarge',
              ),
            ),
          );
          await expectLater(
            endpoints.staff.uploadProductModel(
              builder,
              ByteData.sublistView(fsceneb()),
              productId: 999999,
            ),
            throwsA(
              isA<proto.CuackServerException>().having(
                (e) => e.code,
                'code',
                'productNotFound',
              ),
            ),
          );
        });

        test('requires an admin session', () async {
          await expectLater(
            endpoints.staff.uploadProductModel(
              sessionBuilder,
              ByteData.sublistView(fsceneb()),
              productId: 1,
            ),
            throwsA(anything),
          );

          final session = sessionBuilder.build();
          final user = await const AuthUsers().create(session);
          final member = sessionBuilder.copyWith(
            authentication: AuthenticationOverride.authenticationInfo(
              user.id.toString(),
              const {},
            ),
          );
          await expectLater(
            endpoints.staff.uploadProductModel(
              member,
              ByteData.sublistView(fsceneb()),
              productId: 1,
            ),
            throwsA(isA<proto.CuackServerException>()),
          );
        });

        test(
          'deleteProductModel clears the fields and removes the file',
          () async {
            final builder = await adminSession();
            final id = await productId(builder);
            final path = Uri.parse(
              await endpoints.staff.uploadProductModel(
                builder,
                ByteData.sublistView(fsceneb()),
                productId: id,
              ),
            ).path.substring(1);

            final removed = await endpoints.staff.deleteProductModel(
              builder,
              productId: id,
            );
            expect(removed, isTrue);

            final page = await endpoints.staff.listProducts(
              builder,
              page: 0,
              pageSize: 100,
              includeUnpublished: true,
            );
            final updated = page.items.firstWhere((p) => p.id == id);
            expect(updated.modelUrl, isNull);
            expect(updated.modelBytes, isNull);
            expect(updated.modelAutoRotate, isNull);

            await expectLater(
              builder.build().storage.statFile(
                storageId: 'public',
                path: path,
              ),
              throwsA(isA<CloudStorageFileNotFoundException>()),
            );
          },
        );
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

      group('product content', () {
        test('getProductContent returns seeded specs and care tips', () async {
          final session = await adminSession();
          final content = await endpoints.staff.getProductContent(
            session,
            productId: 1,
          );

          expect(content.product.id, 1);
          expect(content.specs, isNotEmpty);
          expect(content.careTips, isNotEmpty);
          expect(content.specs.first.label, isNotEmpty);
          expect(content.careTips.first.tip, isNotEmpty);
        });

        test('saveProductContent replaces rows and keeps order', () async {
          final session = await adminSession();
          final created = await endpoints.staff.createProduct(
            session,
            makeProduct(published: false),
          );
          final productId = created.id!;

          await endpoints.staff.saveProductContent(
            session,
            productId: productId,
            content: proto.ProductContent(
              product: created,
              specs: [
                proto.ProductSpecRow(label: '  Material  ', value: '  Goma  '),
                proto.ProductSpecRow(label: 'Altura', value: '8 cm'),
              ],
              careTips: [
                proto.CareTipRow(tip: '  Lavar con agua tibia  '),
                proto.CareTipRow(tip: 'No usar disolventes'),
              ],
            ),
          );

          final saved = await endpoints.staff.getProductContent(
            session,
            productId: productId,
          );
          expect(saved.specs.map((s) => s.label), ['Material', 'Altura']);
          expect(saved.specs.map((s) => s.value), ['Goma', '8 cm']);
          expect(saved.careTips.map((c) => c.tip), [
            'Lavar con agua tibia',
            'No usar disolventes',
          ]);

          // El reemplazo es total: guardar de nuevo elimina las filas previas.
          await endpoints.staff.saveProductContent(
            session,
            productId: productId,
            content: proto.ProductContent(
              product: created,
              specs: [proto.ProductSpecRow(label: 'Peso', value: '90 g')],
              careTips: [proto.CareTipRow(tip: 'Secar al aire')],
            ),
          );
          final replaced = await endpoints.staff.getProductContent(
            session,
            productId: productId,
          );
          expect(replaced.specs, hasLength(1));
          expect(replaced.specs.single.label, 'Peso');
          expect(replaced.careTips, hasLength(1));
          expect(replaced.careTips.single.tip, 'Secar al aire');
        });

        test('saveProductContent rejects empty or oversized content', () async {
          final session = await adminSession();
          final created = await endpoints.staff.createProduct(
            session,
            makeProduct(published: false),
          );
          final id = created.id!;

          Future<void> save(
            List<proto.ProductSpecRow> specs,
            List<proto.CareTipRow> tips,
          ) {
            return endpoints.staff.saveProductContent(
              session,
              productId: id,
              content: proto.ProductContent(
                product: created,
                specs: specs,
                careTips: tips,
              ),
            );
          }

          await expectLater(
            save([], [proto.CareTipRow(tip: 'x')]),
            throwsA(
              isA<proto.CuackServerException>().having(
                (e) => e.code,
                'code',
                'specsRequired',
              ),
            ),
          );
          await expectLater(
            save(
              [proto.ProductSpecRow(label: ' ', value: 'x')],
              [proto.CareTipRow(tip: 'x')],
            ),
            throwsA(
              isA<proto.CuackServerException>().having(
                (e) => e.code,
                'code',
                'specsInvalid',
              ),
            ),
          );
          await expectLater(
            save(
              [proto.ProductSpecRow(label: 'a' * 61, value: 'x')],
              [proto.CareTipRow(tip: 'x')],
            ),
            throwsA(
              isA<proto.CuackServerException>().having(
                (e) => e.code,
                'code',
                'specsInvalid',
              ),
            ),
          );
          await expectLater(
            save(
              [proto.ProductSpecRow(label: 'a', value: 'x')],
              const [],
            ),
            throwsA(
              isA<proto.CuackServerException>().having(
                (e) => e.code,
                'code',
                'careTipsRequired',
              ),
            ),
          );
        });

        test(
          'getProductContent rejects non-admin and unknown products',
          () async {
            await expectLater(
              endpoints.staff.getProductContent(sessionBuilder, productId: 1),
              throwsA(anything),
            );
            final session = await adminSession();
            await expectLater(
              endpoints.staff.getProductContent(session, productId: 999999),
              throwsA(
                isA<proto.CuackServerException>().having(
                  (e) => e.code,
                  'code',
                  'productNotFound',
                ),
              ),
            );
          },
        );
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
