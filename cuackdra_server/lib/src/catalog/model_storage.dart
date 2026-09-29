/// Contrato del almacenamiento de modelos 3D, compartido entre el endpoint que
/// los sube (`StaffEndpoint.uploadProductModel`) y la ruta que los sirve
/// (`PublicModelsRoute`).
///
/// Vive aparte de los dos para que el prefijo del storage, el tope de tamaño y
/// la comprobación de cabecera tengan una sola definición: si el endpoint
/// aceptara una extensión que la ruta no sabe servir (o al revés), el fallo
/// aparecería en producción y no en los tests.
library;

/// Prefijo de los modelos dentro del storage `public`.
///
/// Es también el punto donde se monta `PublicModelsRoute`, de modo que
/// `models/<uuid>.fsceneb` se sirve en `<server>/models/<uuid>.fsceneb`.
const String kModelStoragePrefix = 'models/';

/// Extensión de un modelo convertido.
const String kModelFileExtension = 'fsceneb';

/// Tope de bytes de un `.fsceneb`.
///
/// 4 MB es lo que cabe cómodo en el `maxRequestSize` de 10 MB del servidor: el
/// `ByteData` viaja como `decode('<base64>', 'base64')`, así que el cuerpo es
/// ×1.37 y 4 MB ocupan 5.5 MB.
///
/// El límite es del binario convertido, no del `.glb` de origen, porque es lo
/// que se guarda y se sirve. Convertir agranda: medido sobre el pato del repo,
/// 4.83 MB de `.glb` producen 8.59 MB de `.fsceneb`.
const int kMaxModelUploadBytes = 4 * 1024 * 1024;

/// Magic bytes de un contenedor `.fsceneb`: `FSCB` ('F','S','C','B') seguidos
/// de la versión como `uint32` little-endian.
///
/// Leído de un archivo generado por `emitFsceneb` de `flutter_scene` 0.23.0:
/// `46 53 43 42 02 00 00 00 … 4a 53 4f 4e` (el `JSON` del primer chunk).
///
/// Comprobar la cabecera y no solo la extensión es lo que impide que un
/// `.glb`, un ZIP o un `.html` renombrado se guarden como si fueran una escena:
/// la extensión la pone quien llama, y un endpoint de admin es un punto de
/// entrada reachable.
const List<int> kFscenebMagicBytes = [0x46, 0x53, 0x43, 0x42];

/// Versión del contenedor que se acepta.
const int kFscenebVersion = 2;

/// `true` si [bytes] empieza por la cabecera de un `.fsceneb` de la versión
/// admitida.
bool hasFscenebMagicBytes(List<int> bytes) {
  if (bytes.length < kFscenebMagicBytes.length + 4) return false;
  for (var i = 0; i < kFscenebMagicBytes.length; i++) {
    if (bytes[i] != kFscenebMagicBytes[i]) return false;
  }
  // Los 4 bytes siguientes son la versión, little-endian.
  var version = 0;
  for (var i = 4; i < 8; i++) {
    version |= bytes[i] << (8 * (i - 4));
  }
  return version == kFscenebVersion;
}
