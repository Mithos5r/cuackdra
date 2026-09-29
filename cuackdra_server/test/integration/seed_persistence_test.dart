import 'package:cuackdra_server/src/auth/initialize_cuack_auth.dart';
import 'package:cuackdra_server/src/generated/protocol.dart' as proto;
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

/// El seed es destructivo por naturaleza (recrea el catálogo), pero lo que se
/// edita en el admin debe sobrevivir: fotos de producto, noticias y curaciones.
/// Estos tests fijan ese contrato.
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

      /// Ids de la lista [slug] en orden de curaduría, incluidos borradores.
      Future<List<int>> shelfItems(String slug) async {
        final shelf = await proto.CuratedShelf.db.findFirstRow(
          sessionBuilder.build(),
          where: (t) => t.slug.equals(slug),
        );
        if (shelf?.id == null) return const [];
        final items = await proto.CuratedShelfItem.db.find(
          sessionBuilder.build(),
          where: (t) => t.shelfId.equals(shelf!.id!),
          orderBy: (t) => t.position,
        );
        return [for (final item in items) item.productId];
      }

      test(
        're-seed conserva la foto, la galería y el estado del producto',
        () async {
          final session = await adminSession();
          final seeded = await proto.Product.db.find(
            sessionBuilder.build(),
            where: (t) => t.id.equals(1),
          );
          expect(seeded, hasLength(1));

          final adminUrl = 'https://cdn.cuackdra.test/images/pato-admin.png';
          await endpoints.staff.updateProduct(
            session,
            seeded.single.copyWith(
              imageUrl: adminUrl,
              gallery: [adminUrl, 'https://cdn.cuackdra.test/images/extra.png'],
              published: false,
            ),
          );

          await endpoints.admin.seed(sessionBuilder);

          final after = await proto.Product.db.findById(
            sessionBuilder.build(),
            1,
          );
          expect(after, isNotNull);
          expect(after!.imageUrl, adminUrl);
          expect(
            after.gallery,
            [adminUrl, 'https://cdn.cuackdra.test/images/extra.png'],
          );
          expect(after.published, isFalse);
        },
      );

      test(
        're-seed conserva una noticia editada, su orden y su borrador',
        () async {
          final session = await adminSession();
          final news = await endpoints.curation.listNews(session);
          expect(news, isNotEmpty);

          final saved = await endpoints.curation.updateNews(
            session,
            news.first.copyWith(
              title: 'Adopta un Cuack: versión editada',
              excerpt: 'Texto retocado por el admin.',
              category: 'Solidaridad',
              imageUrl: 'https://cdn.cuackdra.test/images/solidaridad.jpg',
            ),
          );
          // Primero se reordena (solo afecta a visibles) y luego se oculta, para
          // que la noticia conserve su posición como borrador.
          await endpoints.curation.setNewsOrder(session, [
            saved.id!,
            for (final n in news.skip(1)) n.id!,
          ]);
          await endpoints.curation.setNewsVisibility(
            session,
            saved.id!,
            visible: false,
          );

          await endpoints.admin.seed(sessionBuilder);

          final after = await endpoints.curation.listNews(session);
          final restored = after.firstWhere((n) => n.id == saved.id);
          expect(restored.title, 'Adopta un Cuack: versión editada');
          expect(restored.excerpt, 'Texto retocado por el admin.');
          expect(restored.category, 'Solidaridad');
          expect(
            restored.imageUrl,
            'https://cdn.cuackdra.test/images/solidaridad.jpg',
          );
          expect(restored.published, isFalse);
          expect(restored.date, saved.date);
          expect(
            after.first.id,
            saved.id,
            reason: 'debe seguir siendo la primera',
          );
        },
      );

      test(
        'una noticia renombrada no reaparece con su título original',
        () async {
          final session = await adminSession();
          final news = await endpoints.curation.listNews(session);
          expect(news, isNotEmpty);
          final original = news.first;

          await endpoints.curation.updateNews(
            session,
            original.copyWith(title: 'Título que el admin cambió'),
          );

          await endpoints.admin.seed(sessionBuilder);

          final after = await endpoints.curation.listNews(session);
          expect(
            after.where((n) => n.title == original.title),
            isEmpty,
            reason: 'el seed no debe reinsertar la noticia ya renombrada',
          );
          expect(
            after.where((n) => n.title == 'Título que el admin cambió'),
            hasLength(1),
          );
        },
      );

      test('re-seed no duplica noticias nuevas creadas en el admin', () async {
        final session = await adminSession();
        final created = await endpoints.curation.createNews(
          session,
          proto.NewsArticle(
            title: 'Cuacktia solo en la app',
            excerpt: 'Exclusiva.',
            category: 'App',
            imageUrl: 'https://cdn.cuackdra.test/images/app.png',
            date: DateTime.now(),
          ),
        );

        await endpoints.admin.seed(sessionBuilder);

        final after = await endpoints.curation.listNews(session);
        expect(after.where((n) => n.id == created.id), hasLength(1));
        expect(after.where((n) => n.title == created.title), hasLength(1));
      });

      test(
        're-seed conserva las curaciones y su orden en las tres listas',
        () async {
          final session = await adminSession();
          await endpoints.curation.setShelf(session, 'novedades', [3, 1, 2]);
          await endpoints.curation.setShelf(session, 'favoritos', [2]);

          await endpoints.admin.seed(sessionBuilder);

          expect(await shelfItems('novedades'), [3, 1, 2]);
          expect(await shelfItems('favoritos'), [2]);
          expect(
            await shelfItems('mas_vendidos'),
            isEmpty,
            reason: 'nadie la curó',
          );
        },
      );

      test('un pato despublicado sigue en su lista tras re-seedear', () async {
        final session = await adminSession();
        final seed = await proto.Product.db.find(
          sessionBuilder.build(),
          where: (t) => t.id.equals(5),
        );
        await endpoints.staff.updateProduct(
          session,
          seed.single.copyWith(published: false),
        );
        await endpoints.curation.setShelf(session, 'novedades', [5, 1]);

        await endpoints.admin.seed(sessionBuilder);

        expect(await shelfItems('novedades'), [5, 1]);
        final after = await proto.Product.db.findById(
          sessionBuilder.build(),
          5,
        );
        expect(after!.published, isFalse);
      });

      test('re-seed sigue reseteando el contenido del catálogo', () async {
        final session = await adminSession();
        final seeded = await proto.Product.db.findById(
          sessionBuilder.build(),
          1,
        );
        await endpoints.staff.updateProduct(
          session,
          seeded!.copyWith(priceCents: 999999),
        );

        await endpoints.admin.seed(sessionBuilder);

        final after = await proto.Product.db.findById(
          sessionBuilder.build(),
          1,
        );
        expect(after!.priceCents, seeded.priceCents);
      });
    },
  );
}
