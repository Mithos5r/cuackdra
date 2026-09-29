import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart';

/// Concrete, application-level JWT token refresh endpoint for Cuackdra.
///
/// The base [RefreshJwtTokensEndpoint] is abstract and must be subclassed by
/// the app so the auth session manager can rotate expired access tokens. The
/// endpoint is registered as `refreshJwtTokens` in the generated dispatch
/// (see `lib/src/generated/endpoints.dart`).
class CuackRefreshJwtTokensEndpoint extends RefreshJwtTokensEndpoint {
  // Implementation inherited from [RefreshJwtTokensEndpoint]: rotates a
  // `refreshAccessToken` (header or httpOnly cookie) into a new AuthSuccess.
}
