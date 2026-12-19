import 'dart:async';

import 'package:serverpod/serverpod.dart';

/// Serves the files of the public cloud storage under `/images/<file>`.
///
/// `StaffEndpoint.uploadProductImage` stores every product image at
/// `images/<uuid>.<ext>` and returns that path, so a stored path such as
/// `images/9f8c1e.png` is publicly available at `<server>/images/9f8c1e.png`.
///
/// It exists so clients can resolve a stored path against their own server URL
/// instead of persisting a URL that hardcodes the host the server happened to
/// be running on when the image was uploaded.
class PublicImagesRoute extends Route {
  PublicImagesRoute() : super(methods: {Method.get, Method.head}, path: '/**');

  /// Only files under this prefix of the storage can be served.
  static const _storagePrefix = 'images/';

  static const _contentTypes = {
    'jpg': MimeType('image', 'jpeg'),
    'jpeg': MimeType('image', 'jpeg'),
    'png': MimeType('image', 'png'),
    'webp': MimeType('image', 'webp'),
    'gif': MimeType('image', 'gif'),
  };

  @override
  FutureOr<Result> handleCall(Session session, Request request) async {
    final requestedPath = request.url.path;
    // The route is mounted at `/images`, so `/images/<file>` maps 1:1 onto the
    // storage path `<file>` prefixed with `images/`.
    final storagePath = requestedPath.startsWith('/')
        ? requestedPath.substring(1)
        : requestedPath;

    if (!storagePath.startsWith(_storagePrefix) ||
        storagePath.contains('..') ||
        storagePath.endsWith('/')) {
      return _notFound();
    }

    final fileName = storagePath.substring(_storagePrefix.length);
    final extension = fileName.contains('.')
        ? fileName.split('.').last.toLowerCase()
        : '';
    final mimeType = _contentTypes[extension] ?? MimeType.octetStream;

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
        // Las subidas nuevas usan UUID y no cambian, pero una imagen puede
        // reemplazarse en el panel: no se cachea de forma inmutable de por vida.
        mutableHeaders['Cache-Control'] = [
          stat.cacheControl ?? 'public, max-age=86400',
        ];
        mutableHeaders['X-Content-Type-Options'] = ['nosniff'];
      });
      return Response.ok(
        body: Body.fromData(
          file.buffer.asUint8List(file.offsetInBytes, file.lengthInBytes),
          mimeType: mimeType,
        ),
        headers: headers,
      );
    } on CloudStorageFileNotFoundException {
      return _notFound();
    }
  }

  Response _notFound() =>
      Response.notFound(body: Body.fromString('Image not found'));
}
