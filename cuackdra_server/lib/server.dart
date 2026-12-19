import 'dart:async';

import 'package:serverpod_cloud_storage/serverpod_cloud_storage.dart';

import 'src/auth/initialize_cuack_auth.dart';
import 'src/cache_busting.dart';
import 'src/generated/serverpod.dart' hide Order;
import 'src/generated/protocol.dart';
import 'src/seed/seed_data.dart';
import 'src/web/middleware/public_assets_cors.dart';
import 'src/web/middleware/security_headers.dart';
import 'src/web/routes/public_images_route.dart';
import 'src/web/routes/public_models_route.dart';
import 'src/web/routes/root.dart';

/// The starting point of the Serverpod server.
void run(List<String> args) async {
  final pod = Serverpod(args);

  // Auth services (Email IDP + Google IDP + JWT tokens)
  initializeCuackAuthServices(pod);

  // Web routes
  pod.webServer.addRoute(RootRoute(), '/');
  pod.webServer.addRoute(RootRoute(), '/index.html');
  pod.webServer.addRoute(
    StaticRoute.withCacheBusting(cacheBustingConfig),
    cacheBustingConfig.mountPrefix,
  );
  // Public cloud storage under /images/<file>, matching the relative paths
  // returned by StaffEndpoint.uploadProductImage.
  pod.webServer.addRoute(PublicImagesRoute(), '/images');
  // 3D models under /models/<file>, matching StaffEndpoint.uploadProductModel.
  pod.webServer.addRoute(PublicModelsRoute(), '/models');
  // Baseline security headers for every web-server response. HSTS is emitted
  // in HTTPS deployments (staging/production configs declare publicScheme).
  pod.webServer.addMiddleware(
    SecurityHeadersMiddleware(
      hsts: pod.config.webServer?.publicScheme == 'https',
    ).call,
    '/',
  );
  // Flutter web fetches these public files cross-origin (admin/storefront run
  // on another port/domain), so without CORS the browser blocks the response.
  pod.webServer.addMiddleware(
    const PublicAssetsCorsMiddleware().call,
    '/images',
  );
  pod.webServer.addMiddleware(
    const PublicAssetsCorsMiddleware().call,
    '/models',
  );

  // Cloud storage
  pod.addCloudStorage(
    await ServerpodCloudProvider.private(
      fallback: () => DatabaseCloudStorage('private'),
    ),
  );
  pod.addCloudStorage(
    await ServerpodCloudProvider.public(
      fallback: () => DatabaseCloudStorage('public'),
    ),
  );

  await pod.start();

  // In development, make sure the catalog and the demo account exist so a fresh
  // database is immediately usable and the demo login ("Invitado") works.
  //
  // It is NOT destructive on every boot: the catalog is only seeded when it is
  // empty and the demo orders only when that user has none. Otherwise restarting
  // the server would throw away whatever was curated or uploaded in the admin
  // (photos, news drafts, shelf order). Pass `--reseed` to force a full reset.
  //
  // Test mode is intentionally excluded: integration tests manage their own
  // seed/rollback lifecycle against the test database.
  if (pod.runMode == ServerpodRunMode.development) {
    unawaited(_autoSeed(pod, force: args.contains('--reseed')));
  }
}

/// Seeds the catalog and demo account when they are missing, discarding any
/// failure silently so a seed problem never blocks the dev server from staying
/// up. With [force] the catalog and the orders are rebuilt from scratch.
Future<void> _autoSeed(Serverpod pod, {required bool force}) async {
  try {
    await pod.withSession((session) async {
      final hasCatalog =
          await Product.db.findFirstRow(
            session,
            where: (t) => t.id.notEquals(null),
          ) !=
          null;
      if (force) {
        await Order.db.deleteWhere(
          session,
          where: (t) => t.id.notEquals(null),
          noReturn: true,
        );
      }
      if (force || !hasCatalog) {
        // ignore: avoid_print
        print(
          force
              ? 'Auto-seed: --reseed, reconstruyendo el catálogo.'
              : 'Auto-seed: catálogo vacío, sembrando datos de ejemplo.',
        );
        await seedCatalog(session);
      }

      // `seedDemoUserData` also (re)creates the demo account, but it wipes the
      // demo cart/orders, so it only runs when there is nothing to preserve.
      final hasOrders =
          await Order.db.findFirstRow(
            session,
            where: (t) => t.id.notEquals(null),
          ) !=
          null;
      if (force || !hasOrders) {
        await seedDemoUserData(session);
      } else {
        // ignore: avoid_print
        print(
          'Auto-seed: ya hay datos; no se resiembra. '
          'Usa `dart run bin/main.dart --reseed` para rehacerlo.',
        );
      }
    });
  } catch (e) {
    // ignore: avoid_print
    print('Auto-seed failed: $e');
  }
}
