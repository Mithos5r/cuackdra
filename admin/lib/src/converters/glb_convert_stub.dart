import 'package:flutter/foundation.dart';

import 'glb_convert_pure.dart';

/// Parámetros de la conversión para `compute`: tiene que ser un objeto
/// enviable al isolate, así que solo lleva bytes y un `bool`.
class ConvertParams {
  const ConvertParams(this.bytes, this.compressTextures);

  final Uint8List bytes;
  final bool compressTextures;
}

/// Convierte en un isolate de fondo (ruta de VM: tests y escritorio).
///
/// En web esta rama no se usa: el import condicional de `glb_to_fsceneb.dart`
/// carga `glb_worker_client.dart`, que va a un Web Worker, porque `compute` en
/// web ejecuta en el hilo principal.
Future<PureConvertedModel> convertOffThread(
  Uint8List glbBytes, {
  bool compressTextures = true,
}) {
  return compute(_convertInIsolate, ConvertParams(glbBytes, compressTextures));
}

PureConvertedModel _convertInIsolate(ConvertParams params) {
  return convertGlbPure(
    params.bytes,
    compressTextures: params.compressTextures,
  );
}
