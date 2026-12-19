/// Resuelve las rutas de imágenes y modelos servidas por el backend.
///
/// `StaffEndpoint.uploadProductImage` guarda cada imagen en el almacenamiento
/// público y devuelve la ruta usada (`images/<uuid>.<ext>`), de modo que el
/// valor almacenado en `Product.imageUrl` puede ser:
///
/// - una ruta relativa (`images/<uuid>.png`), que hay que resolver contra la
///   URL del servidor, o
/// - una URL absoluta (el catálogo de seed usa `picsum.photos`, y un bucket
///   real devolvería la URL de su CDN).
///
/// La función vive en el paquete compartido para que la app y el panel no
/// puedan divergir en cómo interpretan el mismo valor del protocolo.
String resolveServerAsset(String value, String serverBaseUrl) {
  if (value.isEmpty) return value;
  if (value.startsWith('//')) return value;
  final uri = Uri.tryParse(value);
  if (uri != null && uri.hasScheme) return value;
  final base = Uri.tryParse(serverBaseUrl);
  if (base == null || !base.hasScheme) return value;
  return base.resolve(value).toString();
}
