import 'dart:async';

import 'package:serverpod/serverpod.dart';

import '../../catalog/model_storage.dart';

/// Serves the 3D models of the public storage under `/models/<file>`.
///
/// `StaffEndpoint.uploadProductModel` stores every model at
/// `models/<uuid>.fsceneb`, so a stored `models/9f8c1e.fsceneb` is publicly
/// available at `<server>/models/9f8c1e.fsceneb`.
///
/// It mirrors [PublicImagesRoute] so the storefront can resolve a stored path
/// against its own server URL instead of persisting one that hardcodes the host
/// the server was running on at upload time.
class PublicModelsRoute extends Route {
  PublicModelsRoute() : super(methods: {Method.get, Method.head}, path: '/**');

  @override
  FutureOr<Result> handleCall(Session session, Request request) async {
    final requestedPath = request.url.path;
    // The route is mounted at `/models`, so `/models/<file>` maps 1:1 onto the
    // storage path `<file>` prefixed with `models/`.
    final storagePath = requestedPath.startsWith('/')
        ? requestedPath.substring(1)
        : requestedPath;

    if (!storagePath.startsWith(kModelStoragePrefix) ||
        storagePath.contains('..') ||
        storagePath.endsWith('/')) {
      return _notFound();
    }

    final fileName = storagePath.substring(kModelStoragePrefix.length);
    // Only the format the endpoint produces, so a stray object in the storage
    // cannot be served with a content type the renderer will not understand.
    if (!fileName.toLowerCase().endsWith('.$kModelFileExtension')) {
      return _notFound();
    }

    try {
      final stat = await session.storage.statFile(
        storageId: 'public',
        path: storagePath,
      );
      final file = await session.storage.retrieveFile(
        storageId: 'public',
        path: storagePath,
      );
      final headers = Headers.build((mutableHeaders) {
        // Every upload lands on a fresh UUID, so the bytes never change.
        mutableHeaders['Cache-Control'] = [
          stat.cacheControl ?? 'public, max-age=31536000, immutable',
        ];
        // The model is binary, not something a browser should try to execute or
        // sniff as HTML: without this, a file whose bytes happen to start with
        // markup could be interpreted as a document under the server's origin.
        mutableHeaders['X-Content-Type-Options'] = ['nosniff'];
        mutableHeaders['Content-Disposition'] = ['attachment'];
      });
      return Response.ok(
        body: Body.fromData(
          file.buffer.asUint8List(file.offsetInBytes, file.lengthInBytes),
          mimeType: MimeType.octetStream,
        ),
        headers: headers,
      );
    } on CloudStorageFileNotFoundException {
      return _notFound();
    }
  }

  Response _notFound() =>
      Response.notFound(body: Body.fromString('Model not found'));
}
