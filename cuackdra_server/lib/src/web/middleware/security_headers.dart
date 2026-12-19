import 'package:serverpod/serverpod.dart';

/// Adds baseline security headers to every web-server response.
///
/// The storefront and admin run from separate origins, so this covers the
/// server's own web server (status page, public images/models and any static
/// assets). HSTS is only emitted when [hsts] is true (HTTPS deployments).
class SecurityHeadersMiddleware extends MiddlewareObject {
  const SecurityHeadersMiddleware({this.hsts = false});

  final bool hsts;

  static const _contentSecurityPolicy =
      "default-src 'self'; "
      "img-src 'self' data: https:; "
      "style-src 'self' 'unsafe-inline'; "
      "script-src 'self'; "
      "object-src 'none'; "
      "base-uri 'self'; "
      "frame-ancestors 'none'";

  /// Returns [headers] with the security headers applied.
  Headers withSecurityHeaders(Headers headers) => headers.transform((mh) {
    mh['X-Content-Type-Options'] = ['nosniff'];
    mh['X-Frame-Options'] = ['DENY'];
    mh['Referrer-Policy'] = ['strict-origin-when-cross-origin'];
    mh['Permissions-Policy'] = [
      'camera=(), microphone=(), geolocation=(), payment=()',
    ];
    mh['Content-Security-Policy'] = [_contentSecurityPolicy];
    if (hsts) {
      mh['Strict-Transport-Security'] = [
        'max-age=31536000; includeSubDomains',
      ];
    }
  });

  @override
  Handler call(Handler next) {
    return (Request req) async {
      final result = await next(req);
      if (result is Response) {
        return result.copyWith(headers: withSecurityHeaders(result.headers));
      }
      return result;
    };
  }
}
