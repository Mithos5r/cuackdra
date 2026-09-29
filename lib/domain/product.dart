/// Modelo base de dominio compartido para un patito de goma.
/// Es reutilizado por home, buscador y PDP.
class Product {
  final String id;
  final String name;
  final String descriptionShort;
  final String descriptionFull;
  final String series;
  final double price;
  final double? originalPrice;
  final double rating;
  final int reviewCount;
  final int cuackPoints;
  final String imageUrl;
  final List<String> gallery;
  final List<String> badges;
  final String categoryId;
  final String? tintColorHex;
  final int? serialNumber;
  final int? totalEdition;

  /// De dónde sale el modelo 3D del pato, o `null` si no tiene.
  ///
  /// Es un tipo sellado y no un `String?` porque hay dos orígenes que se
  /// comportan de forma distinta: el asset empaquetado del modo mock y la URL
  /// que sirve la API. Con un solo string habría que adivinar por la forma de
  /// la ruta, y ese tipo de heurística se rompe en cuanto el CDN o el modo
  /// mock cambian.
  final ModelSource? model;

  /// Si el modelo gira solo al abrirse. `null` es indistinguible de `false` a la
  /// hora de mostrarlo.
  final bool? modelAutoRotate;

  const Product({
    required this.id,
    required this.name,
    required this.descriptionShort,
    required this.descriptionFull,
    required this.series,
    required this.price,
    this.originalPrice,
    required this.rating,
    required this.reviewCount,
    required this.cuackPoints,
    required this.imageUrl,
    required this.gallery,
    required this.badges,
    this.categoryId = 'todos',
    this.tintColorHex,
    this.serialNumber,
    this.totalEdition,
    this.model,
    this.modelAutoRotate,
  });

  @override
  bool operator ==(Object other) => other is Product && other.id == id;

  @override
  int get hashCode => id.hashCode;
}

/// Origen del modelo 3D de un producto.
sealed class ModelSource {
  const ModelSource();
}

/// Asset empaquetado en la app. Es el caso del modo mock, donde no hay backend
/// y todos los patos comparten el mismo modelo de demostración.
class AssetModelSource extends ModelSource {
  const AssetModelSource(this.assetPath);

  final String assetPath;
}

/// `.fsceneb` que sirve la API en `/models/**`. Llega ya convertido, y como los
/// modelos son inmutables en el servidor, se puede cachear por URL.
class UrlModelSource extends ModelSource {
  const UrlModelSource(this.url);

  final String url;
}
