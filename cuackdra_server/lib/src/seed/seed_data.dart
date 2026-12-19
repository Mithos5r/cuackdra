import 'dart:io';

import 'package:serverpod/serverpod.dart' hide Order;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart';
import 'package:serverpod_auth_idp_server/providers/email.dart';

import '../generated/protocol.dart';
import '../home/curated_shelf_slugs.dart';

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
  const _SeedNews(
    this.title,
    this.excerpt,
    this.category,
    this.imageUrl,
    this.date,
  );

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
    gallery: [
      _debuggerImage,
      _img('debugger2'),
      _img('debugger3'),
      _img('debugger4'),
    ],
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
  _SeedReview(
    'DevLuna',
    5.0,
    'Salvó mi deploy de viernes por la tarde. Lo juro.',
  ),
  _SeedReview(
    'PatoMaster',
    5.0,
    'Calidad de goma excelente y el aroma a vainilla es un plus.',
  ),
  _SeedReview(
    'ColeccionistaAnon',
    4.8,
    'El serial 042/500 encaja perfecto con mi colección.',
  ),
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

/// Admin-owned product state that must survive a re-seed.
///
/// The seed owns the catalog content (descriptions, prices, ratings) but the
/// images, gallery and published flag are edited from the admin, so they are
/// snapshotted before the wipe and restored after the re-insert. Products are
/// matched by [name], which is the only stable identity the seed defines.
class _ProductOverride {
  const _ProductOverride({
    required this.imageUrl,
    required this.gallery,
    required this.published,
    required this.modelUrl,
    required this.modelBytes,
    required this.modelAutoRotate,
  });

  final String imageUrl;
  final List<String> gallery;
  final bool published;

  /// Ruta en el storage publico del modelo 3D subido por el admin, o `null`.
  final String? modelUrl;
  final int? modelBytes;
  final bool? modelAutoRotate;
}

/// Curated shelf contents keyed by shelf slug, with product [name]s and the
/// admin-chosen order.
class _ShelfOverride {
  const _ShelfOverride(this.productNamesByPosition);

  final List<String> productNamesByPosition;
}

/// The slice of the catalog the admin owns, captured before it is wiped.
class _CatalogOverrides {
  const _CatalogOverrides({
    required this.productsByName,
    required this.newsDates,
    required this.shelvesBySlug,
  });

  final Map<String, _ProductOverride> productsByName;

  /// Fechas de las noticias que ya existen. El seed identifica sus artículos por
  /// la fecha, que es lo único que el admin no cambia al editarlos: si se
  /// usara el título, una noticia renombrada dejaría un hueco y el seed insertaría
  /// una copia duplicada.
  final Set<int> newsDates;

  final Map<String, _ShelfOverride> shelvesBySlug;

  bool get isEmpty =>
      productsByName.isEmpty && newsDates.isEmpty && shelvesBySlug.isEmpty;

  /// Reads the current state so it can be restored after the wipe. On a fresh
  /// database this returns an empty set of overrides.
  static Future<_CatalogOverrides> capture(Session session) async {
    final products = await Product.db.find(session);
    final news = await NewsArticle.db.find(session);
    final shelves = await CuratedShelf.db.find(session);
    final items = await CuratedShelfItem.db.find(
      session,
      orderBy: (t) => t.position,
    );

    final productNames = {
      for (final p in products)
        if (p.id != null) p.id!: p.name,
    };
    final shelfSlugs = {
      for (final shelf in shelves)
        if (shelf.id != null) shelf.id!: shelf.slug,
    };

    final itemsByShelf = <int, List<CuratedShelfItem>>{};
    for (final item in items) {
      itemsByShelf.putIfAbsent(item.shelfId, () => []).add(item);
    }

    return _CatalogOverrides(
      productsByName: {
        for (final p in products)
          p.name: _ProductOverride(
            imageUrl: p.imageUrl,
            gallery: p.gallery,
            published: p.published,
            modelUrl: p.modelUrl,
            modelBytes: p.modelBytes,
            modelAutoRotate: p.modelAutoRotate,
          ),
      },
      newsDates: {for (final n in news) n.date.microsecondsSinceEpoch},
      shelvesBySlug: {
        for (final entry in itemsByShelf.entries)
          if (shelfSlugs[entry.key] != null)
            shelfSlugs[entry.key]!: _ShelfOverride([
              for (final item in entry.value)
                if (productNames[item.productId] != null)
                  productNames[item.productId]!,
            ]),
      },
    );
  }
}

/// Loads the Cuackdra catalog, PDP content and news into the database.
///
/// Idempotent: wipes the current catalog tables and re-inserts the full mock
/// dataset. Intended for development only (guarded in `AdminEndpoint`).
///
/// Work done in the admin survives: product images, galleries and visibility,
/// the news (including unpublished ones and their order) and the curated shelf
/// contents. See [_CatalogOverrides.capture] for how identity is matched.
Future<int> seedCatalog(Session session) async {
  final overrides = await _CatalogOverrides.capture(session);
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
    // The shelves themselves are recreated below; only their items are wiped so
    // the admin always finds the three known slugs.
    await CuratedShelfItem.db.deleteWhere(
      session,
      where: (t) => t.id.notEquals(null),
      noReturn: true,
      transaction: tx,
    );
    await CuratedShelf.db.deleteWhere(
      session,
      where: (t) => t.id.notEquals(null),
      noReturn: true,
      transaction: tx,
    );

    final shelfIdsBySlug = <String, int>{};
    for (final shelf in CuratedShelfSlugs.all) {
      final row = await CuratedShelf.db.insertRow(
        session,
        CuratedShelf(slug: shelf),
        transaction: tx,
      );
      shelfIdsBySlug[shelf] = row.id!;
    }

    final categoryIds = <String, int>{};
    for (final category in _categories) {
      final row = await Category.db.insertRow(
        session,
        Category(name: category.name, slug: category.slug),
        transaction: tx,
      );
      categoryIds[category.slug] = row.id!;
    }

    final productIdsByName = <String, int>{};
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
          // El contenido del pato es del seed, pero las fotos y la visibilidad
          // las controla el admin: si avaient cambiado, se respetan.
          imageUrl:
              overrides.productsByName[product.name]?.imageUrl ??
              product.imageUrl,
          gallery:
              overrides.productsByName[product.name]?.gallery ??
              product.gallery,
          badges: product.badges,
          // El modelo 3D también es del admin, no del seed: sin esto, un
          // `--reseed` dejaria el pato apuntando a un `models/<uuid>.fsceneb`
          // que sigue en el storage pero que ninguna fila referencia, y la
          // app dejaria de mostrarlo.
          modelUrl: overrides.productsByName[product.name]?.modelUrl,
          modelBytes: overrides.productsByName[product.name]?.modelBytes,
          modelAutoRotate:
              overrides.productsByName[product.name]?.modelAutoRotate,
          tintColorHex: product.tintColorHex,
          serialNumber: product.serialNumber,
          totalEdition: product.totalEdition,
          published: overrides.productsByName[product.name]?.published ?? true,
          categoryId: product.categorySlug == null
              ? null
              : categoryIds[product.categorySlug],
        ),
        transaction: tx,
      );
      final productId = row.id!;
      productIdsByName[product.name] = productId;
      productCount++;

      for (final feature in _features) {
        await ProductFeature.db.insertRow(
          session,
          ProductFeature(
            label: feature.label,
            icon: feature.icon,
            productId: productId,
          ),
          transaction: tx,
        );
      }
      for (final spec in _specs) {
        await ProductSpec.db.insertRow(
          session,
          ProductSpec(
            label: spec.label,
            value: spec.value,
            productId: productId,
          ),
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

    // Las noticias NO se borran: las que ya existen son trabajo del admin
    // (textos, fotos, orden y borradores) y deben sobrevivir al re-seed. Solo
    // se inserta la del seed cuya fecha no esté ya ocupada, de modo que una
    // noticia renombrada por el admin no se duplique. Si el admin borró una
    // noticia del seed, esta vuelve a aparecer.
    final existingNewsDates = overrides.newsDates;
    for (final news in _news) {
      if (existingNewsDates.contains(news.date.microsecondsSinceEpoch)) {
        continue;
      }
      await NewsArticle.db.insertRow(
        session,
        NewsArticle(
          title: news.title,
          excerpt: news.excerpt,
          category: news.category,
          imageUrl: news.imageUrl,
          date: news.date,
          published: true,
        ),
        transaction: tx,
      );
    }
    await session.db.unsafeSimpleQuery(
      "SELECT setval(pg_get_serial_sequence('news_article', 'id'), "
      'COALESCE((SELECT MAX(id) FROM news_article), 1))',
      transaction: tx,
    );

    // Curaduras: se reconstruyen con los nombres de producto capturados antes
    // del borrado, en el mismo orden que eligió el admin. Los patos que ya no
    // estén en el catálogo se omiten en lugar de romper el seed.
    for (final entry in overrides.shelvesBySlug.entries) {
      final shelfId = shelfIdsBySlug[entry.key];
      if (shelfId == null) continue;
      var position = 0;
      for (final name in entry.value.productNamesByPosition) {
        final productId = productIdsByName[name];
        if (productId == null) continue;
        await CuratedShelfItem.db.insertRow(
          session,
          CuratedShelfItem(
            shelfId: shelfId,
            productId: productId,
            position: position++,
          ),
          transaction: tx,
        );
      }
    }

    // The seed inserts products with explicit ids, which does not advance the
    // underlying Postgres sequence. Reset it so later auto-id inserts
    // (e.g. staff createProduct) do not collide with seeded ids.
    await session.db.unsafeSimpleQuery(
      "SELECT setval(pg_get_serial_sequence('product', 'id'), "
      'COALESCE((SELECT MAX(id) FROM product), 1))',
      transaction: tx,
    );

    return productCount;
  });
}

/// Credenciales de la cuenta demo. En producción/desarrollo se leen de
/// `config/passwords.yaml` (`demoEmail` / `demoPassword`) o de las variables
/// `CUACK_DEMO_EMAIL` / `CUACK_DEMO_PASSWORD`. Solo el modo `test` usa las
/// credenciales de fixture conocidas por la suite de integración.
({String email, String password}) _demoCredentials(Session session) {
  const testEmail = 'duck@maspato.es';
  const testPassword = 'CuackDemo!2026';

  final configuredEmail =
      session.serverpod.getPassword('demoEmail') ??
      Platform.environment['CUACK_DEMO_EMAIL'];
  final configuredPassword =
      session.serverpod.getPassword('demoPassword') ??
      Platform.environment['CUACK_DEMO_PASSWORD'];

  final email = configuredEmail?.trim().isNotEmpty == true
      ? configuredEmail!.trim()
      : (session.server.runMode == 'test' ? testEmail : null);
  final password = configuredPassword?.isNotEmpty == true
      ? configuredPassword!
      : (session.server.runMode == 'test' ? testPassword : null);

  if (email == null || password == null) {
    throw CuackServerException(code: 'demoNotConfigured');
  }
  return (email: email, password: password);
}

/// Creates or updates the demo user (by default `duck@maspato.es` in test
/// mode) with invented data: profile, favorites, cart items and sample
/// orders. Idempotent.
///
/// Intended for development only (guarded in `AdminEndpoint`).
Future<int> seedDemoUserData(Session session) async {
  final demoEmail = _demoCredentials(session).email;
  final demoPassword = _demoCredentials(session).password;
  const demoFullName = 'Cuack de Maspato';
  const demoUserName = 'cuackdemo';

  return session.db.transaction((transaction) async {
    // 1. Ensure AuthUser + email credentials exist.
    final emailIdp = AuthServices.getIdentityProvider<EmailIdp>();
    final authUsers = AuthServices.instance.authUsers;
    final userProfiles = AuthServices.instance.userProfiles;

    // Check if email account already exists.
    var emailAccount = await EmailAccount.db.findFirstRow(
      session,
      where: (t) => t.email.equals(demoEmail.toLowerCase()),
      transaction: transaction,
    );

    AuthUserModel authUser;
    if (emailAccount == null) {
      // Create auth user.
      authUser = await authUsers.create(
        session,
        scopes: const <Scope>{},
        transaction: transaction,
      );

      // Create profile with invented name.
      await userProfiles.createUserProfile(
        session,
        authUser.id,
        UserProfileData(
          email: demoEmail,
          fullName: demoFullName,
          userName: demoUserName,
        ),
        transaction: transaction,
      );

      // Create email credentials (password hashed internally).
      await emailIdp.utils.accountCreation.createEmailAuthentication(
        session,
        authUserId: authUser.id,
        email: demoEmail,
        password: demoPassword,
        transaction: transaction,
      );
    } else {
      authUser = await authUsers.get(
        session,
        authUserId: emailAccount.authUserId,
        transaction: transaction,
      );
    }

    // 2. Ensure ServerUser + Cart exist for the auth user.
    final serverUser = await _ensureServerUser(session, authUser, transaction);

    // 3. Refresh invented data (favorites, cart, orders).
    await _refreshDemoData(session, serverUser, transaction);

    return 0;
  });
}

Future<ServerUser> _ensureServerUser(
  Session session,
  AuthUserModel authUser,
  Transaction transaction,
) async {
  var serverUser = await ServerUser.db.findFirstRow(
    session,
    where: (t) => t.authUserId.equals(authUser.id),
    transaction: transaction,
  );
  serverUser ??= await ServerUser.db.insertRow(
    session,
    ServerUser(
      authUserId: authUser.id,
      level: 'G0',
      levelLabel: 'Patito Recién Nacido',
      ducksInHome: 0,
      cuacksClub: 150,
      ordersMade: 2,
    ),
    transaction: transaction,
  );
  return serverUser;
}

Future<void> _refreshDemoData(
  Session session,
  ServerUser serverUser,
  Transaction transaction,
) async {
  // Clear existing demo data for this serverUser.
  await Favorite.db.deleteWhere(
    session,
    where: (t) => t.serverUserId.equals(serverUser.id!),
    transaction: transaction,
  );
  final existingCart = await Cart.db.findFirstRow(
    session,
    where: (t) => t.serverUserId.equals(serverUser.id!),
    transaction: transaction,
  );
  if (existingCart != null) {
    await CartItem.db.deleteWhere(
      session,
      where: (t) => t.cartId.equals(existingCart.id!),
      transaction: transaction,
    );
  }
  final existingOrder = await Order.db.findFirstRow(
    session,
    where: (t) => t.serverUserId.equals(serverUser.id!),
    transaction: transaction,
  );
  if (existingOrder != null) {
    await OrderItem.db.deleteWhere(
      session,
      where: (t) => t.orderId.equals(existingOrder.id!),
      transaction: transaction,
    );
  }
  await Order.db.deleteWhere(
    session,
    where: (t) => t.serverUserId.equals(serverUser.id!),
    transaction: transaction,
  );

  // Fetch a few products for invented data (by slug or first N).
  final products = await Product.db.find(
    session,
    where: (t) => t.published.equals(true),
    orderByList: (t) => [t.id.asc()],
    limit: 5,
    transaction: transaction,
  );
  if (products.length < 3) return;

  final p1 = products[0];
  final p2 = products[1];
  final p3 = products[2];
  final p4 = products.length > 3 ? products[3] : p1;
  final p5 = products.length > 4 ? products[4] : p2;

  // 3a. Favorites (3 items).
  for (final product in [p1, p3, p5]) {
    await Favorite.db.insertRow(
      session,
      Favorite(serverUserId: serverUser.id!, productId: product.id!),
      transaction: transaction,
    );
  }

  // 3b. Cart (2 items).
  final cart = await _ensureCartFor(session, serverUser, transaction);
  for (final entry in [
    (p2, 2),
    (p4, 1),
  ]) {
    await CartItem.db.insertRow(
      session,
      CartItem(cartId: cart.id!, productId: entry.$1.id!, quantity: entry.$2),
      transaction: transaction,
    );
  }

  // 3c. Orders (2 orders: preparing + delivered).
  // Order 1: preparing (p1 + p2).
  final order1 = await Order.db.insertRow(
    session,
    Order(
      serverUserId: serverUser.id!,
      status: OrderStatus.preparing,
      totalCents: (p1.priceCents * 1) + (p2.priceCents * 2),
      eta: DateTime.now().add(const Duration(minutes: 45)),
      createdAt: DateTime.now().subtract(const Duration(hours: 3)),
      receiverName: 'Lucas Duckman',
      shippingAddress: 'Avenida de los Nenúfares 42, 3º B',
      shippingPostalCode: '28014',
      shippingCity: 'Madrid',
      shippingPhone: '+34 654 321 987',
      paymentMethod: 'card',
      billingSameAsShipping: true,
    ),
    transaction: transaction,
  );
  await OrderItem.db.insertRow(
    session,
    OrderItem(
      orderId: order1.id!,
      productId: p1.id!,
      quantity: 1,
      unitPriceCents: p1.priceCents,
      cuackPointsEarned: p1.cuackPoints * 1,
    ),
    transaction: transaction,
  );
  await OrderItem.db.insertRow(
    session,
    OrderItem(
      orderId: order1.id!,
      productId: p2.id!,
      quantity: 2,
      unitPriceCents: p2.priceCents,
      cuackPointsEarned: p2.cuackPoints * 2,
    ),
    transaction: transaction,
  );

  // Order 2: delivered (p3).
  final order2 = await Order.db.insertRow(
    session,
    Order(
      serverUserId: serverUser.id!,
      status: OrderStatus.delivered,
      totalCents: p3.priceCents * 1,
      eta: DateTime.now().subtract(const Duration(days: 2)),
      createdAt: DateTime.now().subtract(const Duration(days: 4)),
      receiverName: 'Lucas Duckman',
      shippingAddress: 'Avenida de los Nenúfares 42, 3º B',
      shippingPostalCode: '28014',
      shippingCity: 'Madrid',
      shippingPhone: '+34 654 321 987',
      paymentMethod: 'card',
      billingSameAsShipping: true,
    ),
    transaction: transaction,
  );
  await OrderItem.db.insertRow(
    session,
    OrderItem(
      orderId: order2.id!,
      productId: p3.id!,
      quantity: 1,
      unitPriceCents: p3.priceCents,
      cuackPointsEarned: p3.cuackPoints * 1,
    ),
    transaction: transaction,
  );
}

Future<Cart> _ensureCartFor(
  Session session,
  ServerUser serverUser,
  Transaction transaction,
) async {
  var cart = await Cart.db.findFirstRow(
    session,
    where: (t) => t.serverUserId.equals(serverUser.id!),
    transaction: transaction,
  );
  cart ??= await Cart.db.insertRow(
    session,
    Cart(serverUserId: serverUser.id!),
    transaction: transaction,
  );
  return cart;
}
