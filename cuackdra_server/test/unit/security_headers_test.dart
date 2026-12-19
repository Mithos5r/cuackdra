import 'package:cuackdra_server/src/web/middleware/security_headers.dart';
import 'package:relic_core/relic_core.dart';
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

void main() {
  Request request() => RequestInternal.create(
    Method.get,
    Uri.parse('https://app.example.com/'),
    Object(),
  );

  Response okResponse() => Response.ok(body: Body.fromString('ok'));

  group('SecurityHeadersMiddleware', () {
    test('adds baseline security headers without HSTS by default', () async {
      const middleware = SecurityHeadersMiddleware();
      final result = await middleware((_) => okResponse())(request());
      final response = result as Response;

      expect(response.headers['X-Content-Type-Options'], ['nosniff']);
      expect(response.headers['X-Frame-Options'], ['DENY']);
      expect(response.headers['Referrer-Policy'], [
        'strict-origin-when-cross-origin',
      ]);
      expect(response.headers['Permissions-Policy']!.join(), contains('camera=()'));
      expect(
        response.headers['Content-Security-Policy']!.join(),
        contains("frame-ancestors 'none'"),
      );
      expect(response.headers['Strict-Transport-Security'], isNull);
    });

    test('adds HSTS when enabled and preserves existing headers', () async {
      const middleware = SecurityHeadersMiddleware(hsts: true);
      final result = await middleware(
        (_) => Response.ok(
          body: Body.fromString('ok'),
          headers: Headers.build((mh) => mh['Cache-Control'] = ['no-store']),
        ),
      )(request());
      final response = result as Response;

      expect(response.headers['Strict-Transport-Security'], [
        'max-age=31536000; includeSubDomains',
      ]);
      expect(response.headers['Cache-Control'], ['no-store']);
      expect(response.headers['X-Content-Type-Options'], ['nosniff']);
    });
  });
}
