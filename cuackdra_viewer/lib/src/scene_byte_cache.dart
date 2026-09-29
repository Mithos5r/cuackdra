import 'dart:typed_data';

/// Caché LRU de los bytes `.fsceneb` ya descargados, con tope por tamaño.
///
/// Se cachean los **bytes**, no el `Node` que sale de ellos: un `Node` ya
/// tiene un padre y meter el mismo en dos escenas a la vez deja a la segunda
/// en el árbol de la primera. Los bytes son inmutables y se pueden reparsear
/// cheaply, así que la caché es de bytes y el `Node` es de cada carga.
///
/// El límite es de bytes y no de entradas: un modelo pesa hasta 4 MB, así que
/// contar modelos daría una cota de memoria que nadie puede prever.
class SceneByteCache {
  SceneByteCache({this.maxBytes = kDefaultSceneByteCacheBytes})
    : assert(maxBytes > 0, 'maxBytes tiene que ser positivo');

  /// Tope por defecto. Es memoria retenida en el navegador, no disco: 32 MB
  /// guardan ocho modelos completos, más que de sobra para la sesión normal
  /// de alguien mirando patos.
  static const kDefaultSceneByteCacheBytes = 32 * 1024 * 1024;

  /// Tope de bytes retenidos. Las entradas más antigua que no quepan se
  /// expulsan; una entrada mayor que el tope no se cachea en absoluto.
  final int maxBytes;

  /// De menos reciente a más reciente.
  ///
  /// Es la lista de uso de la caché: `peek` saca la entrada de aquí y la
  /// vuelve a insertar, y como en un `Map` de Dart la reinserción la deja al
  /// final, la primera clave es siempre la menos usada recientemente. Esa es
  /// la que expulsa [_evict], y por eso esto es LRU y no FIFO.
  final _entries = <String, Uint8List>{};

  int _usedBytes = 0;

  /// Bytes retenidos ahora mismo.
  int get usedBytes => _usedBytes;

  int get length => _entries.length;

  bool get isEmpty => _entries.isEmpty;

  /// Bytes de [url] si ya se han descargado, o `null` si no.
  Uint8List? peek(String url) {
    final bytes = _entries.remove(url);
    if (bytes == null) return null;
    // Reinsertar al final la convierte en la más reciente.
    _entries[url] = bytes;
    return bytes;
  }

  /// Guarda [bytes] para [url] y devuelve lo que había para esa misma URL.
  ///
  /// Un modelo es inmutable en el servidor, así que un mismo [url] nunca
  /// cambia de contenido: si ya estaba, se ignoran los bytes nuevos y se
  /// devuelve lo cacheado.
  Uint8List? put(String url, Uint8List bytes) {
    final previous = peek(url);
    if (previous != null) return previous;

    if (bytes.lengthInBytes > maxBytes) return null;

    _entries[url] = bytes;
    _usedBytes += bytes.lengthInBytes;
    _evict();
    return null;
  }

  /// Descarga [url] con [fetch] solo si no está ya, y devuelve los bytes.
  ///
  /// Las descargas en vuelo se comparten: dos visores del mismo pato a la vez
  /// hacen una petición, no dos, y el segundo espera al primero.
  Future<Uint8List> bytesFor(String url, Future<Uint8List> Function() fetch) {
    final cached = peek(url);
    if (cached != null) return Future.value(cached);

    final inFlight = _inFlight[url];
    if (inFlight != null) return inFlight;

    final request = fetch().then(
      (bytes) {
        _inFlight.remove(url);
        put(url, bytes);
        return bytes;
      },
      onError: (Object error, StackTrace stackTrace) {
        // Una descarga fallida no se cachea y no envenena las siguientes.
        _inFlight.remove(url);
        Error.throwWithStackTrace(error, stackTrace);
      },
    );

    _inFlight[url] = request;
    return request;
  }

  final _inFlight = <String, Future<Uint8List>>{};

  /// Downloads en curso, para no pedir dos veces lo mismo.
  int get pendingDownloads => _inFlight.length;

  /// Olvida [url]. Devuelve `true` si había algo.
  bool remove(String url) {
    final bytes = _entries.remove(url);
    if (bytes == null) return false;
    _usedBytes -= bytes.lengthInBytes;
    return true;
  }

  void clear() {
    _entries.clear();
    _inFlight.clear();
    _usedBytes = 0;
  }

  /// URLs cacheadas, de la menos reciente a la más reciente.
  Iterable<String> get urls => _entries.keys;

  void _evict() {
    while (_usedBytes > maxBytes && _entries.isNotEmpty) {
      // Se borra por clave y no con remove(): remove() reinserta al final, que
      // es justo lo contrario de lo que se quiere al expulsar.
      final leastRecent = _entries.keys.first;
      final bytes = _entries.remove(leastRecent)!;
      _usedBytes -= bytes.lengthInBytes;
    }
  }
}

/// Caché compartida por defecto.
///
/// Vive aquí y no por instancia porque el objetivo es no volver a bajar el
/// mismo modelo al ir y volver entre PDPs, y cada visor crea su propio loader.
final sharedSceneByteCache = SceneByteCache();
