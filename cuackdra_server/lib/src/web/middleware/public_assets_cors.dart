import 'package:serverpod/serverpod.dart';

/// Adds CORS headers to the public storage routes (`/images/**`, `/models/**`).
///
/// The admin (and the storefront) are Flutter web apps served from a different
/// origin than this web server. `Image.network` and the 3D model loader fetch
/// the files with CORS, so without `Access-Control-Allow-Origin` the browser
/// blocks every uploaded image/model even though the route returns 200.
///
/// The files are public and unauthenticated, so the wildcard origin is safe.
class PublicAssetsCorsMiddleware extends MiddlewareObject {
  const PublicAssetsCorsMiddleware();

  /// Returns [headers] with the CORS headers public assets need.
  static Headers withCorsHeaders(Headers headers) => headers.transform((mh) {
    mh.accessControlAllowOrigin =
        const AccessControlAllowOriginHeader.wildcard();
    mh.accessControlAllowMethods = AccessControlAllowMethodsHeader.methods([
      Method.get,
      Method.head,
      Method.options,
    ]);
    mh.accessControlAllowHeaders =
        const AccessControlAllowHeadersHeader.wildcard();
    mh.crossOriginResourcePolicy = CrossOriginResourcePolicyHeader.crossOrigin;
  });

  @override
  Handler call(Handler next) {
    return (Request req) async {
      // Preflight: answered here so it never reaches the storage routes (which
      // only accept GET/HEAD and would otherwise return 405 without CORS).
      if (req.method == Method.options) {
        return Response.noContent(headers: withCorsHeaders(Headers.empty()));
      }

      final result = await next(req);
      if (result is Response) {
        return result.copyWith(headers: withCorsHeaders(result.headers));
      }
      return result;
    };
  }
}
