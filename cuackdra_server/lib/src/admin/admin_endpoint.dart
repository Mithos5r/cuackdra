import 'package:serverpod/serverpod.dart' hide Order;

import '../generated/protocol.dart';
import '../seed/seed_data.dart';
import '../shared/admin_guard.dart';

/// Administrative endpoints, available only in development.
class AdminEndpoint extends Endpoint {
  /// Loads the Cuackdra catalog, PDP content, news and demo user from the
  /// mock dataset. Only allowed when the server runs in `development` or
  /// `test` mode.
  Future<int> seed(Session session) async {
    await _guardDevelopment(session);
    // Remove existing orders first: their items hold non-cascading FKs to
    // products, which would block the catalog wipe below.
    await Order.db.deleteWhere(
      session,
      where: (t) => t.id.notEquals(null),
      noReturn: true,
    );
    final productCount = await seedCatalog(session);
    await seedDemoUser(session);
    return productCount;
  }

  /// Creates or updates the demo user (duck@maspato.es) with invented data:
  /// profile, favorites, cart items, and sample orders.
  Future<void> seedDemoUser(Session session) async {
    await _guardDevelopment(session);
    await seedDemoUserData(session);
  }

  Future<void> _guardDevelopment(Session session) async {
    final mode = session.server.runMode;
    if (mode == 'test') {
      // La suite de integración usa el seed como fixture sin sesión admin.
      return;
    }
    if (mode != 'development') {
      throw CuackServerException(code: 'seedOnlyInDevelopment');
    }
    // En desarrollo exige sesión de admin para que un anónimo en la LAN no
    // pueda borrar los pedidos vía API.
    await requireAdmin(session);
  }
}
