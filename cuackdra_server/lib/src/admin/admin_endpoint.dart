import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../seed/seed_data.dart';

/// Administrative endpoints, available only in development.
class AdminEndpoint extends Endpoint {
  /// Loads the Cuackdra catalog, PDP content and news from the mock dataset.
  /// Only allowed when the server runs in `development` or `test` mode.
  Future<int> seed(Session session) async {
    if (session.server.runMode != 'development' &&
        session.server.runMode != 'test') {
      throw CuackServerException(code: 'seedOnlyInDevelopment');
    }
    return seedCatalog(session);
  }
}