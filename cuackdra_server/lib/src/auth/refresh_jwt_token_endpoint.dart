import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart';

import '../shared/rate_limit.dart';

/// Concrete, application-level JWT token refresh endpoint for Cuackdra.
///
/// The base [RefreshJwtTokensEndpoint] is abstract and must be subclassed by
/// the app so the auth session manager can rotate expired access tokens. The
/// endpoint is registered as `refreshJwtTokens` in the generated dispatch
/// (see `lib/src/generated/endpoints.dart`).
class CuackRefreshJwtTokensEndpoint extends RefreshJwtTokensEndpoint {
  @override
  @unauthenticatedClientCall
  Future<AuthSuccess> refreshAccessToken(
    final Session session, {
    final String? refreshToken,
  }) async {
    await enforceRateLimit(
      session,
      source: 'auth_refresh',
      key: rateLimitClientKey(session),
      maxAttempts: 60,
      window: const Duration(minutes: 1),
    );
    return super.refreshAccessToken(session, refreshToken: refreshToken);
  }
}
