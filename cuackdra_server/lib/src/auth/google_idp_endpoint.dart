import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/providers/google.dart';

import '../shared/rate_limit.dart';

class GoogleIdpEndpoint extends GoogleIdpBaseEndpoint {
  @override
  Future<AuthSuccess> login(
    final Session session, {
    required final String idToken,
    required final String? accessToken,
  }) async {
    await enforceRateLimit(
      session,
      source: 'google_login',
      key: rateLimitClientKey(session),
      maxAttempts: 30,
      window: const Duration(minutes: 15),
    );
    return super.login(session, idToken: idToken, accessToken: accessToken);
  }

  @override
  Future<AuthSuccess> loginWithCode(
    final Session session, {
    required final String code,
    required final String codeVerifier,
    required final String redirectUri,
  }) async {
    await enforceRateLimit(
      session,
      source: 'google_login_code',
      key: rateLimitClientKey(session),
      maxAttempts: 30,
      window: const Duration(minutes: 15),
    );
    return super.loginWithCode(
      session,
      code: code,
      codeVerifier: codeVerifier,
      redirectUri: redirectUri,
    );
  }
}
