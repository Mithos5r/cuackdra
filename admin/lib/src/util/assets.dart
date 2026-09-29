/// Helpers for the images served by the backend.
///
/// `StaffEndpoint.uploadProductImage` stores every product image in the public
/// cloud storage and returns the path it was stored at (`images/<uuid>.<ext>`),
/// so the value kept in `Product.imageUrl` can either be:
///
/// - a relative path (`images/<uuid>.png`), which must be resolved against the
///   server URL of the app it is being displayed in, or
/// - an absolute URL (the seeded catalog uses `picsum.photos`, and a real cloud
///   bucket would return its own CDN URL).
library;

import 'dart:typed_data';
import 'dart:ui' as ui;

/// Tamaño recomendado para la foto principal de un pato.
///
/// La app la muestra en tarjetas de 140 px de alto y en la PDP a 320 px con
/// `BoxFit.contain`, así que un cuadrado grande es lo que menos recorta.
const ui.Size kRecommendedProductImageSize = ui.Size(1200, 1200);

/// Tamaño recomendado para la imagen de una cuacktia.
///
/// La home la recorta a 240×120 con `BoxFit.cover`, que es exactamente 2:1.
const ui.Size kRecommendedNewsImageSize = ui.Size(1200, 600);

/// Margen de diferencia de proporción que se acepta como "correcto" (5 %).
const double kImageRatioTolerance = 0.05;

/// Resultado de comparar una imagen con el tamaño recomendado.
class DimensionCheck {
  const DimensionCheck({
    required this.width,
    required this.height,
    required this.targetRatio,
  });

  final int width;
  final int height;

  /// ProporciónAncho/alto de la imagen.
  double get ratio => width / height;

  /// ProporciónAncho/alto que se recomienda.
  final double targetRatio;

  /// `true` cuando la imagen se parece a la proporción recomendada.
  bool get matches {
    if (targetRatio == 0) return true;
    final deviation = (ratio - targetRatio).abs() / targetRatio;
    return deviation <= kImageRatioTolerance;
  }

  /// Texto con las medidas reales de la imagen.
  String get sizeLabel => '$width×$height';
}

/// Compara las medidas de una imagen con las recommendations de [recommended].
///
/// Solo mira la proporción, no el tamaño en píxeles: una imagen de 600×600 es
/// válida si lo que se busca es un cuadrado, porque la app la reduce. Es una
/// función pura para poder testearla sin decodificar imágenes.
DimensionCheck checkImageDimensions({
  required int width,
  required int height,
  required ui.Size recommended,
}) {
  return DimensionCheck(
    width: width,
    height: height,
    targetRatio: recommended.width / recommended.height,
  );
}

/// Lee las medidas reales de una imagen codificada en [bytes].
///
/// Devuelve `null` si los bytes no se pueden decodificar, para que un archivo
/// corrupto no impida guardarlo: el aviso dimensional es informativo.
Future<DimensionCheck?> measureImageBytes(
  List<int> bytes, {
  required ui.Size recommended,
}) async {
  ui.Codec? codec;
  try {
    codec = await ui.instantiateImageCodec(Uint8List.fromList(bytes));
    final frameInfo = await codec.getNextFrame();
    final image = frameInfo.image;
    final check = checkImageDimensions(
      width: image.width,
      height: image.height,
      recommended: recommended,
    );
    image.dispose();
    return check;
  } catch (_) {
    return null;
  } finally {
    codec?.dispose();
  }
}

/// Tope de `maxRequestSize` en los yaml del servidor (10 MB).
///
/// `Serverpod` aplica el límite sobre el cuerpo HTTP ya recibido
/// (`req.readAsString(maxLength: maxRequestSize)`), y un `ByteData` viaja como
/// `decode('<base64>', 'base64')` dentro del JSON: el binario se infla ×1.37
/// (base64 ×1.33 más el envoltorio SQL). Por eso el tope en bytes binarios no
/// puede ser el propio `maxRequestSize`.
const int kServerMaxRequestBytes = 10 * 1024 * 1024;

/// Factor de inflado del cuerpo de la petición: base64 (4/3) más el envoltorio
/// `decode('…', 'base64')`.
const double kRequestBodyInflation = 1.37;

/// Tope de bytes binarios que caben en una petición de [kServerMaxRequestBytes].
///
/// 10 MB / 1.37 = 7.65 MB. Se redondea a la baja para dejar sitio al resto del
/// JSON (los otros campos del producto, cabeceras).
const int kMaxBinaryUploadBytes = 7 * 1024 * 1024;

/// Maximum size accepted for a product image.
///
/// Bajado de 8 MB a 7 MB: con el tope anterior, una imagen de 8 MB generaba un
/// cuerpo de 8 × 1.37 = 10.96 MB y el servidor la rechazaba con un 413, es
/// decir, un límite que nunca se podía alcanzar. Ver [kServerMaxRequestBytes].
const kMaxImageUploadBytes = kMaxBinaryUploadBytes;

/// Extensions accepted for a product image, matching the server allowlist.
const kImageUploadExtensions = {'jpg', 'jpeg', 'png', 'webp', 'gif'};

/// Resolves [value] against [serverBaseUrl] when it is a relative path.
///
/// Absolute values (http/https URLs, CDN URLs, `data:` URIs and
/// protocol-relative `//host/path` values) are returned untouched.
String resolveServerAsset(String value, String serverBaseUrl) {
  if (value.isEmpty) return value;
  if (value.startsWith('//')) return value;
  final uri = Uri.tryParse(value);
  if (uri != null && uri.hasScheme) return value;
  final base = Uri.tryParse(serverBaseUrl);
  if (base == null || !base.hasScheme) return value;
  return base.resolve(value).toString();
}

/// Returns the error message for an upload candidate, or `null` when it is
/// valid. Kept pure so it can be tested without a file picker.
String? validateImageUpload({
  required String fileName,
  required int byteLength,
}) {
  final dot = fileName.lastIndexOf('.');
  final extension = dot == -1 ? '' : fileName.substring(dot + 1).toLowerCase();
  if (!kImageUploadExtensions.contains(extension)) {
    return 'Formato no admitido (.jpg, .png, .webp o .gif)';
  }
  if (byteLength <= 0) return 'El archivo está vacío';
  if (byteLength > kMaxImageUploadBytes) {
    final mb = (byteLength / (1024 * 1024)).ceil();
    return 'La imagen pesa $mb MB y el máximo son '
        '${kMaxImageUploadBytes ~/ (1024 * 1024)} MB';
  }
  return null;
}

/// Extension of [fileName] in lower case, without the dot (empty if none).
String imageExtensionOf(String fileName) {
  final dot = fileName.lastIndexOf('.');
  return dot == -1 ? '' : fileName.substring(dot + 1).toLowerCase();
}
