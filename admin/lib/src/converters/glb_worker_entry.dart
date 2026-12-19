import 'dart:js_interop';
import 'dart:js_interop_unsafe';
import 'dart:typed_data';

import 'package:web/web.dart' as web;

import 'glb_convert_pure.dart';

/// Punto de entrada del Web Worker que convierte `.glb` a `.fsceneb` sin
/// bloquear el hilo principal de la vista.
///
/// Este archivo no puede importar `package:flutter`: se compila aparte con
/// `dart compile js` (ver `tool/build_worker.sh`) a `web/glb_worker.dart.js`,
/// que es el binario que el admin abre con `Worker`. La lógica de conversión
/// no está aquí sino en [convertGlbPure], compartida con el hilo principal.
///
/// Protocolo (structured clone, propiedades literales del objeto):
///
///  * Petición: `{buffer: ArrayBuffer, compress: bool}`.
///  * Respuesta buena: `{ok: true, buffer: ArrayBuffer, warnings: List<String>}`,
///    con el `buffer` **transferido** (cero copias de vuelta).
///  * Respuesta mala: `{ok: false, error: String}`.
void main() {
  _scope.onmessage = _onMessage.toJS;
}

/// `self` del worker: `package:web` solo lo expone dentro de
/// `WorkerGlobalScope`, no como global, así que se declara aquí.
@JS('self')
external web.DedicatedWorkerGlobalScope get _scope;

void _onMessage(web.MessageEvent event) {
  final data = event.data;
  if (data == null) return;
  final request = data as JSObject;
  try {
    final buffer = request['buffer']! as JSArrayBuffer;
    final compress = (request['compress']! as JSBoolean).toDart;
    final result = convertGlbPure(
      Uint8List.view(buffer.toDart),
      compressTextures: compress,
    );
    final out = _exactBuffer(result.bytes);

    final reply = JSObject()
      ..['ok'] = true.toJS
      ..['warnings'] = result.warnings.map((w) => w.toJS).toList().toJS
      ..['buffer'] = out.buffer.toJS;
    _scope.postMessage(reply, [out.buffer.toJS].toJS);
  } catch (error) {
    final reply = JSObject()
      ..['ok'] = false.toJS
      ..['error'] = error.toString().toJS;
    _scope.postMessage(reply);
  }
}

/// Devuelve un `Uint8List` que ocupa su `buffer` entero, para que el
/// `ArrayBuffer` que se transfiere contenga exactamente los bytes del modelo
/// (un `Uint8List` puede ser una vista dentro de un `buffer` mayor).
Uint8List _exactBuffer(Uint8List bytes) {
  if (bytes.offsetInBytes == 0 &&
      bytes.lengthInBytes == bytes.buffer.lengthInBytes) {
    return bytes;
  }
  return Uint8List.fromList(bytes);
}
