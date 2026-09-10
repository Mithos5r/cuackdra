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
  });

  @override
  bool operator ==(Object other) => other is Product && other.id == id;

  @override
  int get hashCode => id.hashCode;
}
