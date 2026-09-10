import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

String _img(String seed) => 'https://picsum.photos/seed/$seed/600/600';

const String _debuggerImage =
    'https://lh3.googleusercontent.com/aida/AEtjO1XVGb0WTaU2X7ADoq-EiOVbSw4pG8p_u-ZlAN-LjkBHwSG6S0_-pX4Ji3rQU3mVeCKelLzgnFaRoUbgLyhUUjK25AxV3sOP7TUYeXfu5lCtbGVEMF4OSFk8Zx0Yf6MsML8Vcr8NngIEGJ_-wUrg40_jGec5UfXBv5Zfjjhh4r5VeucpK2bpLVRMDitO0bC4Ysr5XhKdVtSsDV6xCcmFtTdnozBI8XzJYflImYiEo5cLaN30BCoapr57Zm8';

class _SeedCategory {
  const _SeedCategory(this.name, this.slug);

  final String name;
  final String slug;
}

class _SeedProduct {
  const _SeedProduct({
    required this.id,
    required this.name,
    required this.descriptionShort,
    required this.descriptionFull,
    required this.series,
    required this.priceCents,
    this.originalPriceCents,
    required this.rating,
    required this.reviewCount,
    required this.cuackPoints,
    required this.imageUrl,
    required this.gallery,
    required this.badges,
    this.categorySlug,
    this.tintColorHex,
    this.serialNumber,
    this.totalEdition,
  });

  final int id;
  final String name;
  final String descriptionShort;
  final String descriptionFull;
  final String series;
  final int priceCents;
  final int? originalPriceCents;
  final double rating;
  final int reviewCount;
  final int cuackPoints;
  final String imageUrl;
  final List<String> gallery;
  final List<String> badges;
  final String? categorySlug;
  final String? tintColorHex;
  final int? serialNumber;
  final int? totalEdition;
}

class _SeedFeature {
  const _SeedFeature(this.label, this.icon);

  final String label;
  final String icon;
}

class _SeedSpec {
  const _SeedSpec(this.label, this.value);

  final String label;
  final String value;
}

class _SeedReview {
  const _SeedReview(this.author, this.rating, this.comment);

  final String author;
  final double rating;
  final String comment;
}

class _SeedNews {
  const _SeedNews(this.title, this.excerpt, this.category, this.imageUrl, this.date);

  final String title;
  final String excerpt;
  final String category;
  final String imageUrl;
  final DateTime date;
}

const List<_SeedCategory> _categories = [
  _SeedCategory('Todos', 'todos'),
  _SeedCategory('Clásicos', 'clasicos'),
  _SeedCategory('Profesiones', 'profesiones'),
  _SeedCategory('Fantasía', 'fantasia'),
  _SeedCategory('Cine & Series', 'cine'),
  _SeedCategory('Edición Oro', 'oro'),
];

final List<_SeedProduct> _products = [
  _SeedProduct(
    id: 1,
    name: 'Pato Astronauta Galáctico',
    descriptionShort: 'Explora el cosmos con estilo retro-futurista.',
    descriptionFull:
        'Un patito listo para despegar. Su casco espacial y su traje brillante '
        'lo convierten en la pieza favorita de los exploradores del espacio.',
    series: 'Serie CosmoDuck',
    priceCents: 1499,
    rating: 4.9,
    reviewCount: 96,
    cuackPoints: 22,
    imageUrl: _img('astronauta'),
    gallery: [_img('astronauta'), _img('astronauta2'), _img('astronauta3')],
    badges: ['¡Nuevo!'],
    tintColorHex: '0xFFDCFCE7',
  ),
  _SeedProduct(
    id: 2,
    name: 'Pato Chef Pastelero',
    descriptionShort: 'El maestro de los postres de feria.',
    descriptionFull:
        'Con su gorro de chef y su espátula, este patito hornea felicidad '
        'en cada colección. Aroma a vainilla suave incluido.',
    series: 'Serie Gourmand',
    priceCents: 1250,
    rating: 4.8,
    reviewCount: 71,
    cuackPoints: 18,
    imageUrl: _img('chef'),
    gallery: [_img('chef'), _img('chef2')],
    badges: ['¡Nuevo!'],
    categorySlug: 'profesiones',
    tintColorHex: '0xFFFBCFE8',
  ),
  _SeedProduct(
    id: 3,
    name: 'Pato Cyberpunk Neon',
    descriptionShort: 'Vive a 60 fps en la laguna del futuro.',
    descriptionFull:
        'Neón, circuito impreso y actitud. Un patito sacado de la ciudad '
        'de los sueños digitales.',
    series: 'Serie CyberDuck',
    priceCents: 1600,
    rating: 4.9,
    reviewCount: 54,
    cuackPoints: 30,
    imageUrl: _img('cyberpunk'),
    gallery: [_img('cyberpunk'), _img('cyberpunk2')],
    badges: ['¡Nuevo!'],
    tintColorHex: '0xFFDBEAFE',
  ),
  _SeedProduct(
    id: 4,
    name: 'Pato Detective Sherlock',
    descriptionShort: 'El caso de la goma desaparecida. Todo resuelto.',
    descriptionFull:
        'Con su gabardina y su lupa, este patito resuelve los misterios '
        'más embarrados del estanque.',
    series: 'Serie Misterio',
    priceCents: 1350,
    rating: 4.7,
    reviewCount: 43,
    cuackPoints: 20,
    imageUrl: _img('detective'),
    gallery: [_img('detective'), _img('detective2')],
    badges: ['¡Nuevo!'],
    tintColorHex: '0xFFFED7AA',
  ),
  _SeedProduct(
    id: 5,
    name: 'Pato Clásico Cuack',
    descriptionShort: 'El legendario. El original. El de siempre.',
    descriptionFull:
        'El patito que empezó todo. Goma premium, sonido cuack relajante '
        'y un diseño atemporal.',
    series: 'Serie Clásica',
    priceCents: 899,
    rating: 5.0,
    reviewCount: 1200,
    cuackPoints: 12,
    imageUrl: _img('clasico'),
    gallery: [_img('clasico'), _img('clasico2')],
    badges: ['Top Ventas'],
    categorySlug: 'clasicos',
    tintColorHex: '0xFFFEF9C3',
  ),
  _SeedProduct(
    id: 6,
    name: 'Pato Vikingo Valhalla',
    descriptionShort: 'Hijo de Odín. Señor del estanque.',
    descriptionFull:
        'Con su casco con cuernos y su barba pelirroja, este guerrero '
        'nórdico conquista cada bañera.',
    series: 'Serie Guerreros',
    priceCents: 1520,
    rating: 5.0,
    reviewCount: 428,
    cuackPoints: 24,
    imageUrl: _img('vikingo'),
    gallery: [_img('vikingo'), _img('vikingo2')],
    badges: ['Top Ventas'],
    categorySlug: 'fantasia',
    tintColorHex: '0xFFE7EEFF',
  ),
  _SeedProduct(
    id: 7,
    name: 'Pato Unicornio Mágico',
    descriptionShort: 'Un toque de magia para tu colección.',
    descriptionFull:
        'Cuerno arcoíris, crin sedosa y un brillo que hipnotiza. El favorito '
        'de los soñadores.',
    series: 'Serie Fantasía',
    priceCents: 1400,
    rating: 4.8,
    reviewCount: 310,
    cuackPoints: 21,
    imageUrl: _img('unicornio'),
    gallery: [_img('unicornio'), _img('unicornio2')],
    badges: ['Top Ventas'],
    categorySlug: 'fantasia',
    tintColorHex: '0xFFFBCFE8',
  ),
  _SeedProduct(
    id: 8,
    name: 'Pato Gamer RGB',
    descriptionShort: 'Luce tu setup con este patito iluminado.',
    descriptionFull:
        'Iluminación RGB personalizable y una postura de campeón. Ready player '
        'duck.',
    series: 'Serie Gamer',
    priceCents: 1599,
    rating: 4.9,
    reviewCount: 512,
    cuackPoints: 26,
    imageUrl: _img('gamer'),
    gallery: [_img('gamer'), _img('gamer2')],
    badges: ['Top Ventas'],
    tintColorHex: '0xFFDCFCE7',
  ),
  _SeedProduct(
    id: 9,
    name: 'Pato Rubber Duck Debugger',
    descriptionShort: 'Salva tu deploy de viernes por la tarde.',
    descriptionFull:
        'El legendario pato de la programación. Colócalo sobre tu teclado y '
        'declara en voz alta tu bug: el problema se resolverá solo. '
        'Edición limitada para la comunidad Tech & Dev.',
    series: 'Serie Tech & Dev 01',
    priceCents: 1450,
    originalPriceCents: 1700,
    rating: 4.9,
    reviewCount: 184,
    cuackPoints: 25,
    imageUrl: _debuggerImage,
    gallery: [_debuggerImage, _img('debugger2'), _img('debugger3'), _img('debugger4')],
    badges: ['Edición Limitada', '+25 Cuacks'],
    categorySlug: 'profesiones',
    tintColorHex: '0xFFE0F2FE',
    serialNumber: 42,
    totalEdition: 500,
  ),
  _SeedProduct(
    id: 10,
    name: 'Pato Pirata Barbanegra',
    descriptionShort: 'A la caza del tesoro del estanque.',
    descriptionFull:
        'Parche, pata de palo y un tesoro escondido bajo su sombrero. '
        'Ahoy, coleccionista.',
    series: 'Serie Aventuras',
    priceCents: 1299,
    rating: 4.8,
    reviewCount: 88,
    cuackPoints: 20,
    imageUrl: _img('pirata'),
    gallery: [_img('pirata'), _img('pirata2')],
    badges: [],
    tintColorHex: '0xFFFED7AA',
  ),
  _SeedProduct(
    id: 11,
    name: 'Pato Zen Meditación',
    descriptionShort: 'Paz interior, en formato goma.',
    descriptionFull:
        'Cruza de patas, cierra los ojos y encuentra tu ohm interior. '
        'Perfecto para tu escritorio zen.',
    series: 'Serie Wellness',
    priceCents: 1199,
    rating: 5.0,
    reviewCount: 120,
    cuackPoints: 18,
    imageUrl: _img('zen'),
    gallery: [_img('zen'), _img('zen2')],
    badges: [],
    tintColorHex: '0xFFDCFCE7',
  ),
  _SeedProduct(
    id: 12,
    name: 'Pato Rockero 80s',
    descriptionShort: 'Rock and roll en el agua.',
    descriptionFull:
        'Melena, guitarra y un riff que resuena en toda la bañera. '
        'Un clásico del rock.',
    series: 'Serie Música',
    priceCents: 1550,
    rating: 4.9,
    reviewCount: 64,
    cuackPoints: 30,
    imageUrl: _img('rockero'),
    gallery: [_img('rockero'), _img('rockero2')],
    badges: ['Top Ventas'],
    tintColorHex: '0xFFE7EEFF',
  ),
  _SeedProduct(
    id: 13,
    name: 'Pato Médico Pediatra',
    descriptionShort: 'Curando patitos enfermos desde 1984.',
    descriptionFull:
        'Bata blanca, estetoscopio y una sonrisa que cura cualquier mal. '
        'El doctor del estanque.',
    series: 'Serie Profesiones',
    priceCents: 1375,
    rating: 4.7,
    reviewCount: 52,
    cuackPoints: 22,
    imageUrl: _img('medico'),
    gallery: [_img('medico'), _img('medico2')],
    badges: [],
    categorySlug: 'profesiones',
    tintColorHex: '0xFFDBEAFE',
  ),
  _SeedProduct(
    id: 14,
    name: 'Pato Magia Arcoíris',
    descriptionShort: 'Abracaduck, patito a la vista.',
    descriptionFull:
        'Con su varita y su chistera, este ilusionista quita y pone patos '
        'de tu colección.',
    series: 'Serie Fantasía',
    priceCents: 1320,
    rating: 4.8,
    reviewCount: 39,
    cuackPoints: 19,
    imageUrl: _img('mago'),
    gallery: [_img('mago'), _img('mago2')],
    badges: [],
    categorySlug: 'fantasia',
    tintColorHex: '0xFFFBCFE8',
  ),
  _SeedProduct(
    id: 16,
    name: 'Pato Dino T-Rex',
    descriptionShort: 'El rey del baño jurásico.',
    descriptionFull:
        'Con sus bracitos diminutos y su rugido fingido, este dinosaurio '
        'de goma no muerde. Casi.',
    series: 'Serie Dinosaurios',
    priceCents: 1449,
    rating: 4.8,
    reviewCount: 67,
    cuackPoints: 21,
    imageUrl: _img('dino'),
    gallery: [_img('dino'), _img('dino2')],
    badges: ['¡Nuevo!'],
    tintColorHex: '0xFFDCFCE7',
  ),
  _SeedProduct(
    id: 17,
    name: 'Pato Cuackma Flamenco',
    descriptionShort: 'Salsa, candela y pico rosado.',
    descriptionFull:
        'De chistera flamenca y ole. Un patito con mucho arte y más '
        'pico.',
    series: 'Serie Mundo',
    priceCents: 1290,
    rating: 4.7,
    reviewCount: 31,
    cuackPoints: 17,
    imageUrl: _img('flamenco'),
    gallery: [_img('flamenco'), _img('flamenco2')],
    badges: [],
    tintColorHex: '0xFFFBCFE8',
  ),
  _SeedProduct(
    id: 18,
    name: 'Pato Edición Oro',
    descriptionShort: '18 quilates de puro lujo acuático.',
    descriptionFull:
        'Bañado en un acabado dorado de edición limitada. La pieza más '
        'exclusiva del estanque.',
    series: 'Edición Oro',
    priceCents: 4999,
    originalPriceCents: 5999,
    rating: 5.0,
    reviewCount: 210,
    cuackPoints: 80,
    imageUrl: _img('oro'),
    gallery: [_img('oro'), _img('oro2')],
    badges: ['Edición Limitada', 'Top Ventas'],
    categorySlug: 'oro',
    tintColorHex: '0xFFFEF08A',
  ),
];

const List<_SeedFeature> _features = [
  _SeedFeature('Sin BPA', 'verified'),
  _SeedFeature('100% Hermético', 'shield'),
  _SeedFeature('Aroma Vainilla Suave', 'spa'),
  _SeedFeature('Sonido Cuack Relajante', 'volume_up'),
];

const List<_SeedSpec> _specs = [
  _SeedSpec('Dimensiones', '8.5 x 7.5 x 9 cm'),
  _SeedSpec('Peso', '92 g'),
  _SeedSpec('Técnica de sellado', 'Termosellado doble capa'),
  _SeedSpec('Certificaciones', 'CE · ASTM F963'),
];

const List<String> _careTips = [
  'Limpia con agua tibia y un paño de microfibra.',
  'Evita la exposición prolongada al sol directo.',
  'No uses productos químicos abrasivos.',
  'Secado natural tras cada uso.',
];

const List<_SeedReview> _reviews = [
  _SeedReview('DevLuna', 5.0, 'Salvó mi deploy de viernes por la tarde. Lo juro.'),
  _SeedReview('PatoMaster', 5.0, 'Calidad de goma excelente y el aroma a vainilla es un plus.'),
  _SeedReview('ColeccionistaAnon', 4.8, 'El serial 042/500 encaja perfecto con mi colección.'),
];

final List<_SeedNews> _news = [
  _SeedNews(
    'DuckCon 2025: La convención pato del año',
    'Miles de coleccionistas se reunieron en la laguna central para '
        'intercambiar piezas, rarezas y secretos de colección.',
    'Eventos',
    _img('duckcon'),
    DateTime(2025, 5, 12),
  ),
  _SeedNews(
    'Nueva serie: Mitología griega',
    'Zeus, Poseidón y Hércules llegan al estanque. Descubre la colección '
        'que está conquistando a todos los coleccionistas.',
    'Lanzamientos',
    _img('mitologia'),
    DateTime(2025, 5, 3),
  ),
  _SeedNews(
    'Adopta un Cuack: nuestra iniciativa social',
    'Por cada patito de la serie solidaria, donamos uno a hospitales '
        'infantiles. Juntos hacemos el mundo más cuack.',
    'Comunidad',
    _img('adopta'),
    DateTime(2025, 4, 22),
  ),
];

/// Loads the Cuackdra catalog, PDP content and news into the database.
///
/// Idempotent: wipes the current catalog tables and re-inserts the full mock
/// dataset. Intended for development only (guarded in `AdminEndpoint`).
Future<int> seedCatalog(Session session) async {
  return session.db.transaction((tx) async {
    await Product.db.deleteWhere(
      session,
      where: (t) => t.id.notEquals(null),
      noReturn: true,
      transaction: tx,
    );
    await Category.db.deleteWhere(
      session,
      where: (t) => t.id.notEquals(null),
      noReturn: true,
      transaction: tx,
    );
    await NewsArticle.db.deleteWhere(
      session,
      where: (t) => t.id.notEquals(null),
      noReturn: true,
      transaction: tx,
    );

    final categoryIds = <String, int>{};
    for (final category in _categories) {
      final row = await Category.db.insertRow(
        session,
        Category(name: category.name, slug: category.slug),
        transaction: tx,
      );
      categoryIds[category.slug] = row.id!;
    }

    var productCount = 0;
    for (final product in _products) {
      final row = await Product.db.insertRow(
        session,
        Product(
          id: product.id,
          name: product.name,
          descriptionShort: product.descriptionShort,
          descriptionFull: product.descriptionFull,
          series: product.series,
          priceCents: product.priceCents,
          originalPriceCents: product.originalPriceCents,
          ratingScore: product.rating,
          reviewCount: product.reviewCount,
          cuackPoints: product.cuackPoints,
          imageUrl: product.imageUrl,
          gallery: product.gallery,
          badges: product.badges,
          tintColorHex: product.tintColorHex,
          serialNumber: product.serialNumber,
          totalEdition: product.totalEdition,
          published: true,
          categoryId: product.categorySlug == null
              ? null
              : categoryIds[product.categorySlug],
        ),
        transaction: tx,
      );
      final productId = row.id!;
      productCount++;

      for (final feature in _features) {
        await ProductFeature.db.insertRow(
          session,
          ProductFeature(label: feature.label, icon: feature.icon, productId: productId),
          transaction: tx,
        );
      }
      for (final spec in _specs) {
        await ProductSpec.db.insertRow(
          session,
          ProductSpec(label: spec.label, value: spec.value, productId: productId),
          transaction: tx,
        );
      }
      for (final tip in _careTips) {
        await CareTip.db.insertRow(
          session,
          CareTip(tip: tip, productId: productId),
          transaction: tx,
        );
      }
      for (final review in _reviews) {
        await Review.db.insertRow(
          session,
          Review(
            author: review.author,
            rating: review.rating,
            comment: review.comment,
            productId: productId,
          ),
          transaction: tx,
        );
      }
    }

    for (final news in _news) {
      await NewsArticle.db.insertRow(
        session,
        NewsArticle(
          title: news.title,
          excerpt: news.excerpt,
          category: news.category,
          imageUrl: news.imageUrl,
          date: news.date,
        ),
        transaction: tx,
      );
    }

    return productCount;
  });
}