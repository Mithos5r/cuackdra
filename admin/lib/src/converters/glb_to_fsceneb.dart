import 'dart:typed_data';

// El importador de flutter_scene no forma parte de la API pública del paquete
// (no está exportado desde `lib/scene.dart` ni `lib/fscene.dart`): vive bajo
// `src/` y se marca como interno, así que hay que desactivar el lint
// `implementation_imports`.
//
// Es el único punto del proyecto que depende de una API interna ajena, y por eso
// `flutter_scene` está pineado en 0.23.0 sin `^` tanto en admin/pubspec.yaml
// como en cuackdra_viewer/pubspec.yaml: si una actualización moviera
// `importGlbToFscenebBytes`, el fallo sería de compilación y aquí, no un
// `Null check operator used on a null value` en producción.
// ignore: implementation_imports
import 'package:flutter_scene/src/importer/in_memory_import.dart';

/// Tope del `.fsceneb` convertido, en bytes.
///
/// El servidor acepta 4 MB por modelo (F3). Con el factor de inflado del cuerpo
/// de la petición (×1.37, porque un `ByteData` viaja como base64 dentro del
/// JSON) son 5.5 MB de los 10 MB de `maxRequestSize`.
///
/// Ojo con el tamaño: convertir **agranda** el archivo. Medido sobre
/// `assets/models/flutter_duck.glb`, 4.83 MB se convierten en 8.59 MB (×1.78),
/// así que un `.glb` de más de 2.2 MB no entra. Y como el modelo de ejemplo no
/// tiene texturas, `compressTextures` no cambia nada en él: la palanca para
/// caber está en optimizar la malla en origen (decimar, cuantizar), no en los
/// flags del importador.
const int kMaxConvertedModelBytes = 4 * 1024 * 1024;

/// Error al convertir un `.glb` a `.fsceneb`.
class ModelConversionException implements Exception {
  const ModelConversionException(this.message);

  final String message;

  @override
  String toString() => message;
}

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
  /// Seense en el admin en vez de dejar que el servidor rechace la petición: la
  /// conversión ya está hecha y el usuario tiene los bytes delante, así que
  /// decirle ahora "esto pesa 8.6 MB y el máximo son 4 MB" es mucho más útil que
  /// un error genérico tras subir 5 MB.
  String? get overLimitReason {
    if (!exceedsLimit) return null;
    return       'Al convertirlo el modelo pasa de $sourceSizeLabel a $sizeLabel '
        'y el máximo son ${formatBytes(kMaxConvertedModelBytes)}. '
        'Optimiza la malla en origen (menos vértices o posiciones cuantizadas) '
        'antes de subirlo.';
  }
}

/// Convierte un `.glb` a `.fsceneb` íntegramente en el navegador.
///
/// No escribe nada a disco ni toca la red: el admin previsualiza el resultado y,
/// si convence, lo sube ya convertido. Así el servidor nunca recibe un `.glb` y
/// no necesita ningún importador instalado.
///
/// [compressTextures] activa la compresión de texturas del importador. Reduce el
/// `.fsceneb` a cambio de tiempo de CPU: en un portátil con 5 MB de `.glb` son
/// unos segundos.
ConvertedModel convertGlbToFsceneb(
  Uint8List glbBytes, {
  bool compressTextures = true,
}) {
  if (glbBytes.isEmpty) {
    throw const ModelConversionException('El archivo está vacío');
  }
  if (!_looksLikeGlb(glbBytes)) {
    throw const ModelConversionException(
      'El archivo no es un .glb válido (no empieza por la cabecera glTF)',
    );
  }

  final warnings = <String>[];
  final Uint8List converted;
  try {
    converted = importGlbToFscenebBytes(
      glbBytes,
      compressTextures: compressTextures,
      onWarning: (warning) => warnings.add(warning.message),
    );
  } catch (error) {
    throw ModelConversionException('No se pudo convertir el modelo: $error');
  }

  if (converted.isEmpty) {
    throw const ModelConversionException(
      'La conversión ha devuelto un modelo vacío',
    );
  }

  return ConvertedModel(
    bytes: converted,
    sourceBytes: glbBytes.length,
    warnings: List.unmodifiable(warnings),
  );
}

/// Comprueba la cabecera de un `.glb` (magic `glTF` + versión 2).
///
/// No es una validación completa, pero detecta el caso real de que alguien
/// suba un `.gltf` renombrado a `.glb` o un ZIP, que si no llegaría al
/// importador a fallar con un error mucho menos legible.
bool _looksLikeGlb(Uint8List bytes) {
  if (bytes.length < 12) return false;
  final magic = String.fromCharCodes(bytes.sublist(0, 4));
  final version = bytes[4] |
      (bytes[5] << 8) |
      (bytes[6] << 16) |
      (bytes[7] << 24);
  return magic == 'glTF' && version == 2;
}

/// Tamaño legible a partir de bytes, con la convención de 1 decimal en MB.
String formatBytes(int bytes) {
  if (bytes < 1024) return '$bytes B';
  if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(0)} KB';
  return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
}
