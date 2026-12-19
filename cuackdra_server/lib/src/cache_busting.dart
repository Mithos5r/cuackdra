import 'dart:io';

import 'package:serverpod/serverpod.dart';

/// Cache busting configuration.
/// Used in WidgetRoutes to cache-bust asset paths.
///
/// La ruta se resuelve de forma absoluta (configurable con
/// `CUACK_WEB_STATIC_DIR`) para no depender del directorio de trabajo desde el
/// que se lance el servidor (systemd, Docker, IDE, etc.).
final cacheBustingConfig = CacheBustingConfig(
  mountPrefix: '/web',
  fileSystemRoot: _resolveWebStaticDir(),
);

Directory _resolveWebStaticDir() {
  final configured = Platform.environment['CUACK_WEB_STATIC_DIR'];
  if (configured != null && configured.trim().isNotEmpty) {
    return Directory(configured.trim()).absolute;
  }
  return Directory('web/static').absolute;
}
