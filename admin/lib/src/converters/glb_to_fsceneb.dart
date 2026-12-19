import 'dart:typed_data';

import 'glb_convert_pure.dart';
// En web (sin `dart.library.io`) carga el cliente del Web Worker; en VM, el
// isolate. Las dos ramas exponen el mismo `convertOffThread`.
import 'glb_worker_client.dart'
    if (dart.library.io) 'glb_convert_stub.dart'
    as converter;

export 'glb_convert_pure.dart' show ModelConversionException;

/// Tope del `.fsceneb` convertido, en bytes.
///
/// El servidor acepta 4 MB por modelo (F3). Con el factor de inflado del cuerpo
/// de la petición (×1.37, porque un `ByteData` viaja como base64 dentro del
/// JSON) son 5.5 MB de los 10 MB de `maxRequestSize`.
///
/// Ojo con el tamaño: convertir **agranda** el archivo. Medido sobre
/// `assets/models/flutter_duck.glb`, 4.83 MB se convierten en 8.60 MB en VM
/// (×1.78) y en 7.62 MB en el navegador (×1.58): el gzip del paquete `archive`
/// comprime distinto según la plataforma, y el de peor caso es el VM, así que un
/// `.glb` de más de 2.2 MB no entra. Y como el modelo de ejemplo no tiene
/// texturas, `compressTextures` no cambia nada en él: la palanca para caber está
/// en optimizar la malla en origen (decimar, cuantizar), no en los flags del
/// importador.
const int kMaxConvertedModelBytes = 4 * 1024 * 1024;

/// Resultado de convertir un modelo, con los tamaños de entrada y salida para
/// poder enseñarlos en el admin.
class ConvertedModel {
  const ConvertedModel({
    required this.bytes,
    required this.sourceBytes,
    required this.warnings,
  });

  /// El `.fsceneb` ya en memoria, listo para previsualizar o subir.
  final Uint8List bytes;

  /// Tamaño del `.glb` de origen, en bytes.
  final int sourceBytes;

  /// Avisos no fatales del importador (texturas que no se pudieron codificar,
  /// materiales sin soporte…). No impiden convertir.
  final List<String> warnings;

  int get byteLength => bytes.length;

  bool get exceedsLimit => byteLength > kMaxConvertedModelBytes;

  /// Tamaño legible, para la interfaz.
  String get sizeLabel => formatBytes(byteLength);

  /// Tamaño legible del origen.
  String get sourceSizeLabel => formatBytes(sourceBytes);

  /// Explicación de por qué el modelo no se puede subir, o `null` si cabe.
  ///
  /// Se enseñan en el admin en vez de dejar que el servidor rechace la
  /// petición: la conversión ya está hecha y el usuario tiene los bytes delante,
  /// así que decirle ahora "esto pesa 8.6 MB y el máximo son 4 MB" es mucho más
  /// útil que un error genérico tras subir 5 MB.
  String? get overLimitReason {
    if (!exceedsLimit) return null;
    return 'Al convertirlo el modelo pasa de $sourceSizeLabel a $sizeLabel '
        'y el máximo son ${formatBytes(kMaxConvertedModelBytes)}. '
        'Optimiza la malla en origen (menos vértices o posiciones cuantizadas) '
        'antes de subirlo.';
  }
}

/// Convierte un `.glb` a `.fsceneb` íntegramente en el navegador, **sin
/// bloquear la vista**: en web el trabajo corre en un Web Worker (en VM, en un
/// isolate), así que el caller puede pintar su estado de "Convirtiendo…" y
/// seguir respondiendo mientras dura la conversión.
///
/// No escribe nada a disco ni toca la red: el admin previsualiza el resultado y,
/// si convence, lo sube ya convertido. Así el servidor nunca recibe un `.glb` y
/// no necesita ningún importador instalado.
///
/// [compressTextures] activa la compresión de texturas del importador. Reduce el
/// `.fsceneb` a cambio de tiempo de CPU: en un portátil con 5 MB de `.glb` son
/// unos segundos.
///
/// Si el worker no puede arrancar (binario no desplegado, CSP…), se cae a la
/// conversión en el hilo principal para no dejar al usuario sin respuesta: la
/// conversión funcionaría igual, pero la vista se bloquearía durante ella.
Future<ConvertedModel> convertGlbToFsceneb(
  Uint8List glbBytes, {
  bool compressTextures = true,
}) async {
  // Rechazo inmediato en el hilo principal, sin abrir el worker para nada.
  validateGlbBytes(glbBytes);

  // Cede el hilo un instante para que el "Convirtiendo…" del caller llegue a
  // pintarse antes de cualquier bloqueo (sobre todo en el fallback).
  await Future<void>.delayed(Duration.zero);
  PureConvertedModel converted;
  try {
    converted = await converter.convertOffThread(
      glbBytes,
      compressTextures: compressTextures,
    );
  } on ModelConversionException {
    // Falló dentro del worker: el error ya es el que se enseña al usuario.
    rethrow;
  } catch (_) {
    // Worker no disponible (u otro fallo de arranque): conversión local.
    converted = convertGlbPure(glbBytes, compressTextures: compressTextures);
  }

  return ConvertedModel(
    bytes: converted.bytes,
    sourceBytes: glbBytes.length,
    warnings: converted.warnings,
  );
}

/// Tamaño legible a partir de bytes, con la convención de 1 decimal en MB.
String formatBytes(int bytes) {
  if (bytes < 1024) return '$bytes B';
  if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(0)} KB';
  return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
}
