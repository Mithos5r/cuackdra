import 'dart:typed_data';

import 'package:flutter_scene/fscene.dart' show loadFscenebBytes;
import 'package:flutter_scene/scene.dart' show Node, loadScene;
import 'package:http/http.dart' as http;

import 'scene_byte_cache.dart';

/// Error al obtener o parsear una escena 3D.
class SceneLoadException implements Exception {
  const SceneLoadException(this.message);

  final String message;

  @override
  String toString() => 'SceneLoadException: $message';
}

/// Fuente de una escena 3D.
///
/// Existe para que [SceneViewer] no sepa de dónde salen los bytes: el
/// storefront sirve un `.fsceneb` por HTTP, el modo mock carga un asset
/// empaquetado y el panel de administración previsualiza un `.glb` recién
/// convertido en memoria, sin tocar el disco ni la red.
abstract class SceneLoader {
  const SceneLoader();

  /// Carga la escena y devuelve su nodo raíz.
  Future<Node> load();
}

/// Carga una escena desde un asset empaquetado en la app (`.glb` o
/// `.fsceneb`, según lo que declare el `pubspec.yaml`).
class AssetSceneLoader extends SceneLoader {
  const AssetSceneLoader(this.assetPath);

  final String assetPath;

  @override
  Future<Node> load() => loadScene(assetPath);
}

/// Carga una escena desde bytes `.fsceneb` ya en memoria.
///
/// Es el camino del preview del admin: el `.glb` se convierte con
/// `importGlbToFscenebBytes` y el resultado se pasa directamente, sin
/// escribir nada a disco.
class BytesSceneLoader extends SceneLoader {
  BytesSceneLoader(this.bytes);

  final Uint8List bytes;

  @override
  Future<Node> load() async => loadFscenebBytes(bytes);
}

/// Descarga un `.fsceneb` y lo carga.
///
/// A diferencia de los otros dos, [load] sí puede fallar por red, por lo que
/// conviene cachear la respuesta: los modelos son inmutables en el servidor
/// (`Cache-Control: immutable`), así que la caché de disco del navegador o del
/// cliente HTTP los resuelve sin volver a pedirlo.
class UrlSceneLoader extends SceneLoader {
  // El campo es privado y el parámetro no puede ser un initializing formal
  // (`this._client` daría un parámetro nombrado privado, que Dart no admite).
  // ignore: prefer_initializing_formals
  const UrlSceneLoader(this.url, {http.Client? client}) : _client = client;

  final String url;
  final http.Client? _client;

  @override
  Future<Node> load() async {
    final client = _client ?? http.Client();
    try {
      final response = await client.get(Uri.parse(url));
      if (response.statusCode != 200) {
        throw SceneLoadException('HTTP ${response.statusCode} al pedir $url');
      }
      return loadFscenebBytes(response.bodyBytes);
    } finally {
      if (_client == null) client.close();
    }
  }
}

/// Descarga un `.fsceneb` reutilizando los bytes de una [SceneByteCache].
///
/// Es el loader que usa el storefront: un modelo pesa hasta 4 MB y abrir la PDP
/// de un pato, cerrar y volver a abrir no debería volver a pagar la descarga.
/// El parseo se repite porque [Node] no se puede compartir entre escenas.
///
/// La caché es un detalle interno: si el modelo no cabe en ella, la descarga
/// sigue funcionando igual, solo que sin guardar.
class CachedUrlSceneLoader extends SceneLoader {
  // No puede ser `const` porque la caché por defecto es un objeto mutable
  // compartido por toda la app.
  CachedUrlSceneLoader(this.url, {SceneByteCache? cache, http.Client? client})
    : _cache = cache ?? sharedSceneByteCache,
      // El campo es privado y el parámetro no puede ser un initializing formal
      // (`this._client` daría un parámetro nombrado privado, que Dart no admite).
      // ignore: prefer_initializing_formals
      _client = client;

  final String url;
  final SceneByteCache _cache;
  final http.Client? _client;

  @override
  Future<Node> load() async {
    final bytes = await _cache.bytesFor(url, _download);
    return loadFscenebBytes(bytes);
  }

  Future<Uint8List> _download() async {
    final client = _client ?? http.Client();
    try {
      final response = await client.get(Uri.parse(url));
      if (response.statusCode != 200) {
        throw SceneLoadException('HTTP ${response.statusCode} al pedir $url');
      }
      return response.bodyBytes;
    } finally {
      if (_client == null) client.close();
    }
  }
}
