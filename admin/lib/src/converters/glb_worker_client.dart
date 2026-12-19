import 'dart:async';
import 'dart:js_interop';
import 'dart:js_interop_unsafe';
import 'dart:typed_data';

import 'package:web/web.dart' as web;

import 'glb_convert_pure.dart';

/// Señala que el Web Worker no se pudo usar (binario no desplegado, error de
/// carga, CSP…): el orquestador cae entonces a la conversión en el hilo
/// principal.
class WorkerUnavailableException implements Exception {
  const WorkerUnavailableException(this.message);

  final String message;

  @override
  String toString() => message;
}

/// Convierte un `.glb` en un Web Worker efímero, creado y destruido para cada
/// conversión, para no dejar un heap de dart2js residente en la página.
///
/// El binario es `web/glb_worker.dart.js` (ver `tool/build_worker.sh`), servido
/// junto al resto de la app. El protocolo está documentado en
/// `glb_worker_entry.dart`.
///
/// Lanza [WorkerUnavailableException] si el worker no puede arrancar y
/// `ModelConversionException` si la conversión dentro del worker falla.
Future<PureConvertedModel> convertOffThread(
  Uint8List glbBytes, {
  bool compressTextures = true,
}) async {
  final completer = Completer<PureConvertedModel>();

  final web.Worker worker;
  try {
    worker = web.Worker(Uri.base.resolve('glb_worker.dart.js').toString().toJS);
  } catch (error) {
    throw WorkerUnavailableException('No se pudo abrir el worker: $error');
  }

  worker.onmessage = ((web.MessageEvent event) {
    if (completer.isCompleted) return;
    final data = event.data;
    if (data == null) return;
    final reply = data as JSObject;
    final ok = (reply['ok']! as JSBoolean).toDart;
    if (ok) {
      final buffer = reply['buffer']! as JSArrayBuffer;
      final warnings = (reply['warnings']! as JSArray<JSString>).toDart
          .map((warning) => warning.toDart)
          .toList(growable: false);
      completer.complete(
        PureConvertedModel(
          bytes: Uint8List.view(buffer.toDart),
          warnings: List.unmodifiable(warnings),
        ),
      );
    } else {
      completer.completeError(
        ModelConversionException((reply['error']! as JSString).toDart),
      );
    }
  }).toJS;

  worker.onerror = ((web.ErrorEvent event) {
    if (completer.isCompleted) return;
    completer.completeError(
      WorkerUnavailableException('El worker falló: ${event.message}'),
    );
  }).toJS;

  worker.onmessageerror = ((web.Event event) {
    if (completer.isCompleted) return;
    completer.completeError(
      const WorkerUnavailableException('El worker envió un mensaje ilegible'),
    );
  }).toJS;

  try {
    // Sin transferir el ArrayBuffer de entrada: si el worker no llega a
    // arrancar, los bytes tienen que seguir intactos para el fallback.
    final request = JSObject()
      ..['buffer'] = Uint8List.fromList(glbBytes).buffer.toJS
      ..['compress'] = compressTextures.toJS;
    worker.postMessage(request);
    return await completer.future;
  } finally {
    worker.terminate();
  }
}
