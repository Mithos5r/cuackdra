import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart' as auth_core;

import '../generated/protocol.dart';

/// Stable per-client key for rate limiting (remote IP, or `unknown` when the
/// session has no HTTP request such as internal calls).
String rateLimitClientKey(Session session) {
  final remote = session.request?.connectionInfo.remote.address;
  return remote?.toString() ?? 'unknown';
}

/// Records one attempt for [key] in the `(cuackdra, source)` bucket and throws
/// `tooManyRequests` when [maxAttempts] within [window] is exceeded.
///
/// Uses the auth module's database-backed limiter so the counters survive
/// rollbacks and work across server restarts. Disabled in `test` mode by
/// default to keep integration fixtures deterministic; tests can opt in with
/// [enforceInTest].
Future<void> enforceRateLimit(
  Session session, {
  required String source,
  required String key,
  required int maxAttempts,
  required Duration window,
  bool enforceInTest = false,
}) async {
  if (!enforceInTest && session.server.runMode == 'test') return;
  final limiter = auth_core.DatabaseRateLimiter(
    auth_core.RateLimiterConfig(
      domain: 'cuackdra',
      source: source,
      maxAttempts: maxAttempts,
      timeframe: window,
    ),
  );
  final allowed = await limiter.tryRecordAttempt(session, key: key);
  if (!allowed) {
    throw CuackServerException(code: 'tooManyRequests');
  }
}
