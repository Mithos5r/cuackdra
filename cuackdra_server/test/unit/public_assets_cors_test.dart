import 'package:cuackdra_server/src/web/middleware/public_assets_cors.dart';
import 'package:relic_core/relic_core.dart';
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

void main() {
  const middleware = PublicAssetsCorsMiddleware();

  Request request(Method method) => RequestInternal.create(
    method,
    Uri.parse('http://localhost:8082/images/9f8c.png'),
    Object(),
  );

  Response okResponse() => Response.ok(
    body: Body.fromString('png', mimeType: MimeType('image', 'png')),
    headers: Headers.build((mh) {
      mh['Cache-Control'] = ['public, max-age=31536000, immutable'];
      mh['Content-Type'] = ['image/png'];
    }),
  );

  group('PublicAssetsCorsMiddleware', () {
    test('adds CORS headers to GET and HEAD responses', () async {
      for (final method in [Method.get, Method.head]) {
        final handler = middleware((_) => okResponse());
        final result = await handler(request(method));

        expect(result, isA<Response>());
        final response = result as Response;
        expect(
          response.headers.accessControlAllowOrigin,
          const AccessControlAllowOriginHeader.wildcard(),
        );
        expect(
          response.headers.crossOriginResourcePolicy,
          CrossOriginResourcePolicyHeader.crossOrigin,
        );
        expect(
          response.headers.accessControlAllowMethods?.methods,
          containsAll([Method.get, Method.head, Method.options]),
        );
        expect(
          response.headers.accessControlAllowHeaders?.isWildcard,
          isTrue,
        );
        // Headers already set by the route are kept.
        expect(
          response.headers['Cache-Control']!.join(','),
          contains('immutable'),
        );
        expect(response.mimeType, MimeType('image', 'png'));
      }
    });

    test('answers OPTIONS preflight without calling the route', () async {
      var called = false;
      final handler = middleware((_) {
        called = true;
        return okResponse();
      });

      final result = await handler(request(Method.options));

      expect(called, isFalse);
      final response = result as Response;
      expect(response.statusCode, 204);
      expect(
        response.headers.accessControlAllowOrigin,
        const AccessControlAllowOriginHeader.wildcard(),
      );
      expect(
        response.headers.accessControlAllowHeaders?.isWildcard,
        isTrue,
      );
    });

    test('applies to routes mounted under /images', () async {
      final router = RelicRouter()
        ..get('/images/**', (_) => okResponse())
        ..use('/images', middleware.call);

      final result = await router.call(request(Method.get));

      final response = result as Response;
      expect(response.statusCode, 200);
      expect(
        response.headers.accessControlAllowOrigin,
        const AccessControlAllowOriginHeader.wildcard(),
      );
    });

    test('adds CORS headers to error responses too', () async {
      final handler = middleware(
        (_) => Response.notFound(body: Body.fromString('Image not found')),
      );

      final result = await handler(request(Method.get));

      final response = result as Response;
      expect(response.statusCode, 404);
      expect(
        response.headers.accessControlAllowOrigin,
        const AccessControlAllowOriginHeader.wildcard(),
      );
    });
  });
}
