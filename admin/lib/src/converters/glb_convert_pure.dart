import 'dart:typed_data';

// Es el único punto del proyecto que depende de una API interna ajena, y por eso
// `flutter_scene` está pineado en 0.23.0 sin `^` tanto en admin/pubspec.yaml
// como en cuackdra_viewer/pubspec.yaml: si una actualización moviera
// `importGlbToFscenebBytes`, el fallo sería de compilación y aquí, no un
// `Null check operator used on a null value` en producción.
//
// Este archivo tiene que seguir sin importar `package:flutter`: es el que
// compila aparte con `dart compile js` para el Web Worker (ver
// `tool/build_worker.sh`) y ahí no hay SDK de Flutter.
// ignore: implementation_imports
import 'package:flutter_scene/src/importer/in_memory_import.dart';

/// Error al convertir un `.glb` a `.fsceneb`.
class ModelConversionException implements Exception {
  const ModelConversionException(this.message);

  final String message;

  @override
  String toString() => message;
}

/// Resultado de la conversión pura: los bytes del `.fsceneb` y los avisos, sin
/// tipos de Flutter, para poder viajar del Worker al hilo principal.
class PureConvertedModel {
  const PureConvertedModel({required this.bytes, required this.warnings});

  final Uint8List bytes;

  /// Avisos no fatales del importador (texturas que no se pudieron codificar,
  /// materiales sin soporte…). No impiden convertir.
  final List<String> warnings;
}

/// Convierte un `.glb` a `.fsceneb` de forma síncrona y pura, sin tocar ni la
/// red ni el disco.
///
/// Es el núcleo que ejecutan tanto el hilo principal (fallback y tests) como el
/// Web Worker: validación, importador y avisos viven aquí para que las dos rutas
/// no puedan divergir.
PureConvertedModel convertGlbPure(
  Uint8List glbBytes, {
  bool compressTextures = true,
}) {
  validateGlbBytes(glbBytes);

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

  return PureConvertedModel(
    bytes: converted,
    warnings: List.unmodifiable(warnings),
  );
}

/// Comprueba que [glbBytes] puede pasar al importador, con los errores que el
/// admin enseña tal cual.
///
/// Es barato y corre en el hilo principal antes de abrir el worker: un archivo
/// vacío o renombrado a mano se rechaza al instante, sin esperar a que el
/// worker arranque.
void validateGlbBytes(Uint8List glbBytes) {
  if (glbBytes.isEmpty) {
    throw const ModelConversionException('El archivo está vacío');
  }
  if (!looksLikeGlb(glbBytes)) {
    throw const ModelConversionException(
      'El archivo no es un .glb válido (no empieza por la cabecera glTF)',
    );
  }
}

/// Comprueba la cabecera de un `.glb` (magic `glTF` + versión 2).
///
/// No es una validación completa, pero detecta el caso real de que alguien
/// suba un `.gltf` renombrado a `.glb` o un ZIP, que si no llegaría al
/// importador a fallar con un error mucho menos legible.
bool looksLikeGlb(Uint8List bytes) {
  if (bytes.length < 12) return false;
  final magic = String.fromCharCodes(bytes.sublist(0, 4));
  final version =
      bytes[4] | (bytes[5] << 8) | (bytes[6] << 16) | (bytes[7] << 24);
  return magic == 'glTF' && version == 2;
}
