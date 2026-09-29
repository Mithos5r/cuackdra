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

      Future<TestSessionBuilder> adminSession() async {
        final login = await endpoints.emailIdp.login(
          sessionBuilder,
          email: demoEmail,
          password: demoPassword,
        );
        return sessionBuilder.copyWith(
          authentication: AuthenticationOverride.authenticationInfo(
            login.authUserId.toString(),
            const {},
          ),
        );
      }

      /// El seed conserva lo curado en el admin, así que cada test que necesita
      /// una lista vacía la vacía explícitamente.
      Future<void> clearShelves() async {
        final session = await adminSession();
        for (final slug in ['novedades', 'mas_vendidos', 'favoritos']) {
          await endpoints.curation.setShelf(session, slug, const []);
        }
      }

      Future<List<proto.Product>> publishedProducts() async {
        final session = sessionBuilder.build();
        return proto.Product.db.find(
          session,
          where: (t) => t.published.equals(true),
          orderBy: (t) => t.id,
        );
      }

      group('authorization', () {
        test('unauthenticated calls throw', () async {
          await expectLater(
            endpoints.curation.listShelf(sessionBuilder, 'novedades'),
            throwsA(anything),
          );
          await expectLater(
            endpoints.curation.listNews(sessionBuilder),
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
            endpoints.curation.listShelf(session, 'novedades'),
            throwsA(isA<proto.CuackServerException>()),
          );
          await expectLater(
            endpoints.curation.setShelf(session, 'novedades', const [1]),
            throwsA(isA<proto.CuackServerException>()),
          );
        });
      });

      group('curated shelves', () {
        test('an empty shelf falls back to the default list', () async {
          final session = await adminSession();
          final products = await publishedProducts();

          expect(
            await endpoints.curation.listShelf(session, 'novedades'),
            isEmpty,
          );

          final feed = await endpoints.home.feed(sessionBuilder);
          expect(feed.novedades.length, 4);
          expect(
            feed.novedades.map((p) => p.id).toList(),
            products.reversed.take(4).map((p) => p.id).toList(),
          );
        });

        test(
          'setShelf stores the given order and the feed follows it',
          () async {
            final session = await adminSession();
            final products = await publishedProducts();
            final ids = [products[1].id!, products[0].id!, products[2].id!];

            await endpoints.curation.setShelf(session, 'novedades', ids);

            expect(
              await endpoints.curation.listShelf(session, 'novedades'),
              ids,
            );

            final feed = await endpoints.home.feed(sessionBuilder);
            expect(feed.novedades.map((p) => p.id).toList(), ids);
          },
        );

        test('setShelf replaces the previous curation', () async {
          final session = await adminSession();
          final products = await publishedProducts();

          await endpoints.curation.setShelf(session, 'novedades', [
            products[0].id!,
            products[1].id!,
          ]);
          await endpoints.curation.setShelf(session, 'novedades', [
            products[3].id!,
          ]);

          expect(
            await endpoints.curation.listShelf(session, 'novedades'),
            [products[3].id!],
          );
        });

        test('setShelf ignores repeated ids', () async {
          final session = await adminSession();
          final products = await publishedProducts();
          final first = products[0].id!;

          await endpoints.curation.setShelf(session, 'novedades', [
            first,
            first,
            products[1].id!,
          ]);

          expect(
            await endpoints.curation.listShelf(session, 'novedades'),
            [first, products[1].id!],
          );
        });

        test('setShelf rejects unknown products', () async {
          final session = await adminSession();

          await expectLater(
            endpoints.curation.setShelf(session, 'novedades', const [99999]),
            throwsA(isA<proto.CuackServerException>()),
          );
        });

        test('unknown slugs are rejected', () async {
          final session = await adminSession();

          await expectLater(
            endpoints.curation.listShelf(session, 'inventada'),
            throwsA(isA<proto.CuackServerException>()),
          );
          await expectLater(
            endpoints.curation.setShelf(session, 'inventada', const [1]),
            throwsA(isA<proto.CuackServerException>()),
          );
        });

        test('the three shelves are independent', () async {
          final session = await adminSession();
          final products = await publishedProducts();

          await endpoints.curation.setShelf(session, 'mas_vendidos', [
            products[2].id!,
          ]);
          await endpoints.curation.setShelf(session, 'favoritos', [
            products[4].id!,
          ]);

          expect(
            await endpoints.curation.listShelf(session, 'mas_vendidos'),
            [products[2].id!],
          );
          expect(
            await endpoints.curation.listShelf(session, 'favoritos'),
            [products[4].id!],
          );
          await clearShelves();
          expect(
            await endpoints.curation.listShelf(session, 'novedades'),
            isEmpty,
          );
        });

        test(
          'unpublished products stay curated but do not reach the feed',
          () async {
            final session = await adminSession();
            final products = await publishedProducts();
            final draft = await endpoints.staff.createProduct(
              session,
              proto.Product(
                name: 'Pato en borrador curado',
                descriptionShort: 'Borrador que el admin dejó en novedades',
                descriptionFull:
                    'No debe salir en la home mientras sea borrador.',
                series: 'Borrador',
                priceCents: 1000,
                ratingScore: 5,
                reviewCount: 0,
                cuackPoints: 50,
                imageUrl: '',
                gallery: const [],
                badges: const [],
                published: false,
              ),
            );

            await endpoints.curation.setShelf(session, 'novedades', [
              draft.id!,
              products[0].id!,
            ]);

            // The panel keeps it so the curation is not lost.
            expect(
              await endpoints.curation.listShelf(session, 'novedades'),
              [draft.id!, products[0].id!],
            );

            final feed = await endpoints.home.feed(sessionBuilder);
            expect(feed.novedades.map((p) => p.id).toList(), [products[0].id!]);
          },
        );
      });

      group('favoritos (Amor Patónico)', () {
        test('is empty by default and does not fall back', () async {
          await clearShelves();
          final feed = await endpoints.home.feed(sessionBuilder);
          expect(feed.favoritos, isEmpty);
        });

        test('returns the curated list', () async {
          final session = await adminSession();
          final products = await publishedProducts();
          final ids = [products[3].id!, products[5].id!];

          await endpoints.curation.setShelf(session, 'favoritos', ids);

          final feed = await endpoints.home.feed(sessionBuilder);
          expect(feed.favoritos.map((p) => p.id).toList(), ids);
        });
      });

      group('topSellers', () {
        test('aggregates units from non cancelled orders', () async {
          final session = await adminSession();
          final products = await publishedProducts();
          // The seed creates one preparing order (p1 x1, p2 x2) and one
          // delivered order (p3 x1).
          final top = await endpoints.curation.topSellers(session);

          expect(top.map((t) => t.units).toList(), [2, 1, 1]);
          expect(top.map((t) => t.product.id).toList(), [
            products[1].id,
            products[0].id,
            products[2].id,
          ]);
        });

        test('excludes cancelled orders', () async {
          final session = await adminSession();
          final session0 = session.build();
          final products = await publishedProducts();
          final order = await proto.Order.db.insertRow(
            session0,
            proto.Order(
              serverUserId: 1,
              status: proto.OrderStatus.cancelled,
              totalCents: 0,
              billingSameAsShipping: true,
              createdAt: DateTime.now(),
            ),
          );
          await proto.OrderItem.db.insertRow(
            session0,
            proto.OrderItem(
              orderId: order.id!,
              productId: products[9].id!,
              quantity: 99,
              unitPriceCents: 100,
              cuackPointsEarned: 0,
            ),
          );

          final top = await endpoints.curation.topSellers(session);
          expect(
            top.map((t) => t.product.id),
            isNot(contains(products[9].id)),
          );
        });

        test('honours the limit and rejects invalid ones', () async {
          final session = await adminSession();

          expect(
            (await endpoints.curation.topSellers(session, limit: 1)).length,
            1,
          );
          await expectLater(
            endpoints.curation.topSellers(session, limit: 0),
            throwsA(isA<proto.CuackServerException>()),
          );
          await expectLater(
            endpoints.curation.topSellers(session, limit: 101),
            throwsA(isA<proto.CuackServerException>()),
          );
        });
      });

      group('cuackticias', () {
        proto.NewsArticle makeArticle({
          String title = 'Noticia de prueba',
          DateTime? date,
        }) {
          return proto.NewsArticle(
            title: title,
            excerpt: 'Resumen de la noticia de prueba.',
            category: 'Comunidad',
            imageUrl: 'https://example.test/600x600',
            date: date ?? DateTime(2025, 6, 1),
            published: true,
          );
        }

        test('the seed leaves the three news visible', () async {
          final session = await adminSession();
          final news = await endpoints.curation.listNews(session);

          expect(news, hasLength(3));
          expect(news.every((n) => n.published), isTrue);
        });

        test('createNews adds a visible article to the feed', () async {
          final session = await adminSession();
          final created = await endpoints.curation.createNews(
            session,
            makeArticle(title: 'Nueva del admin'),
          );
          expect(created.id, isNotNull);

          final feed = await endpoints.home.feed(sessionBuilder);
          expect(
            feed.cuackticias.map((n) => n.title),
            contains('Nueva del admin'),
          );
        });

        test('setNewsVisibility hides and shows an article', () async {
          final session = await adminSession();
          final news = await endpoints.curation.listNews(session);
          final target = news.first;

          await endpoints.curation.setNewsVisibility(
            session,
            target.id!,
            visible: false,
          );

          var visible = await endpoints.curation.listNews(
            session,
            includeHidden: false,
          );
          expect(visible.map((n) => n.id), isNot(contains(target.id)));

          final feed = await endpoints.home.feed(sessionBuilder);
          expect(feed.cuackticias.map((n) => n.id), isNot(contains(target.id)));

          await endpoints.curation.setNewsVisibility(
            session,
            target.id!,
            visible: true,
          );
          visible = await endpoints.curation.listNews(
            session,
            includeHidden: false,
          );
          expect(visible.map((n) => n.id), contains(target.id));
        });

        test('setNewsOrder drives the feed order', () async {
          final session = await adminSession();
          final news = await endpoints.curation.listNews(session);
          final reversed = news.reversed.map((n) => n.id!).toList();

          await endpoints.curation.setNewsOrder(session, reversed);

          final feed = await endpoints.home.feed(sessionBuilder);
          expect(feed.cuackticias.map((n) => n.id).toList(), reversed);
        });

        test('setNewsOrder rejects unknown ids', () async {
          final session = await adminSession();

          await expectLater(
            endpoints.curation.setNewsOrder(session, const [99999]),
            throwsA(isA<proto.CuackServerException>()),
          );
        });

        test('updateNews and deleteNews edit the feed', () async {
          final session = await adminSession();
          final created = await endpoints.curation.createNews(
            session,
            makeArticle(title: 'Titular viejo'),
          );

          final updated = await endpoints.curation.updateNews(
            session,
            created.copyWith(title: 'Titular nuevo', published: false),
          );
          expect(updated.title, 'Titular nuevo');

          var feed = await endpoints.home.feed(sessionBuilder);
          expect(
            feed.cuackticias.map((n) => n.id),
            isNot(contains(created.id)),
          );

          await endpoints.curation.deleteNews(session, created.id!);
          final remaining = await endpoints.curation.listNews(session);
          expect(remaining.map((n) => n.id), isNot(contains(created.id)));

          await expectLater(
            endpoints.curation.updateNews(session, created),
            throwsA(isA<proto.CuackServerException>()),
          );
        });
      });
    },
  );
}
