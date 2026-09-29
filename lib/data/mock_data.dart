import '../domain/home_domain.dart';
import '../domain/pdp_domain.dart';
import '../domain/product.dart';
import '../domain/profile_domain.dart';
import '../domain/search_domain.dart';

/// Imagen del pato Debugger extraída del prototipo (Google CDN).
const String kDebuggerImage =
    'https://lh3.googleusercontent.com/aida/AEtjO1XVGb0WTaU2X7ADoq-EiOVbSw4pG8p_u-ZlAN-LjkBHwSG6S0_-pX4Ji3rQU3mVeCKelLzgnFaRoUbgLyhUUjK25AxV3sOP7TUYeXfu5lCtbGVEMF4OSFk8Zx0Yf6MsML8Vcr8NngIEGJ_-wUrg40_jGec5UfXBv5Zfjjhh4r5VeucpK2bpLVRMDitO0bC4Ysr5XhKdVtSsDV6xCcmFtTdnozBI8XzJYflImYiEo5cLaN30BCoapr57Zm8';

String _img(String seed) => 'https://picsum.photos/seed/$seed/600/600';

/// Modelo de demostración para todo el catálogo en modo mock.
///
/// El modo mock no tiene backend, así que no hay `/models/**` al que pedir un
/// `.fsceneb`: el modelo va empaquetado en el bundle. Todos los patos
/// comparten el mismo, lo cual es aceptable porque el modo mock existe para
/// enseñar la interfaz, no para juzgar los modelos. En producción cada pato
/// tiene el suyo o ninguno, y sin ninguno la PDP no ofrece 3D.
const kMockModel = AssetModelSource('assets/models/flutter_duck.glb');

abstract final class MockData {
  static final List<Product> novedades = List.unmodifiable([
    Product(
      id: '1',
      name: 'Pato Astronauta Galáctico',
      descriptionShort: 'Explora el cosmos con estilo retro-futurista.',
      descriptionFull:
          'Un patito listo para despegar. Su casco espacial y su traje brillante '
          'lo convierten en la pieza favorita de los exploradores del espacio.',
      series: 'Serie CosmoDuck',
      price: 14.99,
      rating: 4.9,
      reviewCount: 96,
      cuackPoints: 22,
      model: kMockModel,
      imageUrl: _img('astronauta'),
      gallery: [_img('astronauta'), _img('astronauta2'), _img('astronauta3')],
      badges: ['¡Nuevo!'],
      tintColorHex: '0xFFDCFCE7',
    ),
    Product(
      id: '2',
      name: 'Pato Chef Pastelero',
      descriptionShort: 'El maestro de los postres de feria.',
      descriptionFull:
          'Con su gorro de chef y su espátula, este patito hornea felicidad '
          'en cada colección. Aroma a vainilla suave incluido.',
      series: 'Serie Gourmand',
      price: 12.50,
      rating: 4.8,
      reviewCount: 71,
      cuackPoints: 18,
      model: kMockModel,
      imageUrl: _img('chef'),
      gallery: [_img('chef'), _img('chef2')],
      badges: ['¡Nuevo!'],
      categoryId: 'profesiones',
      tintColorHex: '0xFFFBCFE8',
    ),
    Product(
      id: '3',
      name: 'Pato Cyberpunk Neon',
      descriptionShort: 'Vive a 60 fps en la laguna del futuro.',
      descriptionFull:
          'Neón, circuito impreso y actitud. Un patito sacado de la ciudad '
          'de los sueños digitales.',
      series: 'Serie CyberDuck',
      price: 16.00,
      rating: 4.9,
      reviewCount: 54,
      cuackPoints: 30,
      model: kMockModel,
      imageUrl: _img('cyberpunk'),
      gallery: [_img('cyberpunk'), _img('cyberpunk2')],
      badges: ['¡Nuevo!'],
      tintColorHex: '0xFFDBEAFE',
    ),
    Product(
      id: '4',
      name: 'Pato Detective Sherlock',
      descriptionShort: 'El caso de la goma desaparecida. Todo resuelto.',
      descriptionFull:
          'Con su gabardina y su lupa, este patito resuelve los misterios '
          'más embarrados del estanque.',
      series: 'Serie Misterio',
      price: 13.50,
      rating: 4.7,
      reviewCount: 43,
      cuackPoints: 20,
      model: kMockModel,
      imageUrl: _img('detective'),
      gallery: [_img('detective'), _img('detective2')],
      badges: ['¡Nuevo!'],
      tintColorHex: '0xFFFED7AA',
    ),
  ]);

  static final List<Product> masVendidos = List.unmodifiable([
    Product(
      id: '5',
      name: 'Pato Clásico Cuack',
      descriptionShort: 'El legendario. El original. El de siempre.',
      descriptionFull:
          'El patito que empezó todo. Goma premium, sonido cuack relajante '
          'y un diseño atemporal.',
      series: 'Serie Clásica',
      price: 8.99,
      rating: 5.0,
      reviewCount: 1200,
      cuackPoints: 12,
      model: kMockModel,
      imageUrl: _img('clasico'),
      gallery: [_img('clasico'), _img('clasico2')],
      badges: ['Top Ventas'],
      categoryId: 'clasicos',
      tintColorHex: '0xFFFEF9C3',
    ),
    Product(
      id: '6',
      name: 'Pato Vikingo Valhalla',
      descriptionShort: 'Hijo de Odín. Señor del estanque.',
      descriptionFull:
          'Con su casco con cuernos y su barba pelirroja, este guerrero '
          'nórdico conquista cada bañera.',
      series: 'Serie Guerreros',
      price: 15.20,
      rating: 5.0,
      reviewCount: 428,
      cuackPoints: 24,
      model: kMockModel,
      imageUrl: _img('vikingo'),
      gallery: [_img('vikingo'), _img('vikingo2')],
      badges: ['Top Ventas'],
      categoryId: 'fantasia',
      tintColorHex: '0xFFE7EEFF',
    ),
    Product(
      id: '7',
      name: 'Pato Unicornio Mágico',
      descriptionShort: 'Un toque de magia para tu colección.',
      descriptionFull:
          'Cuerno arcoíris, crin sedosa y un brillo que hipnotiza. El favorito '
          'de los soñadores.',
      series: 'Serie Fantasía',
      price: 14.00,
      rating: 4.8,
      reviewCount: 310,
      cuackPoints: 21,
      model: kMockModel,
      imageUrl: _img('unicornio'),
      gallery: [_img('unicornio'), _img('unicornio2')],
      badges: ['Top Ventas'],
      categoryId: 'fantasia',
      tintColorHex: '0xFFFBCFE8',
    ),
    Product(
      id: '8',
      name: 'Pato Gamer RGB',
      descriptionShort: 'Luce tu setup con este patito iluminado.',
      descriptionFull:
          'Iluminación RGB personalizable y una postura de campeón. Ready player '
          'duck.',
      series: 'Serie Gamer',
      price: 15.99,
      rating: 4.9,
      reviewCount: 512,
      cuackPoints: 26,
      model: kMockModel,
      imageUrl: _img('gamer'),
      gallery: [_img('gamer'), _img('gamer2')],
      badges: ['Top Ventas'],
      tintColorHex: '0xFFDCFCE7',
    ),
  ]);

  static final List<Product> fullCatalog = List.unmodifiable([
    Product(
      id: '9',
      name: 'Pato Rubber Duck Debugger',
      descriptionShort: 'Salva tu deploy de viernes por la tarde.',
      descriptionFull:
          'El legendario pato de la programación. Colócalo sobre tu teclado y '
          'declara en voz alta tu bug: el problema se resolverá solo. '
          'Edición limitada para la comunidad Tech & Dev.',
      series: 'Serie Tech & Dev 01',
      price: 14.50,
      originalPrice: 17.00,
      rating: 4.9,
      reviewCount: 184,
      cuackPoints: 25,
      model: kMockModel,
      imageUrl: kDebuggerImage,
      gallery: [
        kDebuggerImage,
        _img('debugger2'),
        _img('debugger3'),
        _img('debugger4'),
      ],
      badges: ['Edición Limitada', '+25 Cuacks'],
      categoryId: 'profesiones',
      tintColorHex: '0xFFE0F2FE',
      serialNumber: 42,
      totalEdition: 500,
    ),
    Product(
      id: '10',
      name: 'Pato Pirata Barbanegra',
      descriptionShort: 'A la caza del tesoro del estanque.',
      descriptionFull:
          'Parche, pata de palo y un tesoro escondido bajo su sombrero. '
          'Ahoy, coleccionista.',
      series: 'Serie Aventuras',
      price: 12.99,
      rating: 4.8,
      reviewCount: 88,
      cuackPoints: 20,
      model: kMockModel,
      imageUrl: _img('pirata'),
      gallery: [_img('pirata'), _img('pirata2')],
      badges: [],
      tintColorHex: '0xFFFED7AA',
    ),
    Product(
      id: '11',
      name: 'Pato Zen Meditación',
      descriptionShort: 'Paz interior, en formato goma.',
      descriptionFull:
          'Cruza de patas, cierra los ojos y encuentra tu ohm interior. '
          'Perfecto para tu escritorio zen.',
      series: 'Serie Wellness',
      price: 11.99,
      rating: 5.0,
      reviewCount: 120,
      cuackPoints: 18,
      model: kMockModel,
      imageUrl: _img('zen'),
      gallery: [_img('zen'), _img('zen2')],
      badges: [],
      tintColorHex: '0xFFDCFCE7',
    ),
    Product(
      id: '12',
      name: 'Pato Rockero 80s',
      descriptionShort: 'Rock and roll en el agua.',
      descriptionFull:
          'Melena, guitarra y un riff que resuena en toda la bañera. '
          'Un clásico del rock.',
      series: 'Serie Música',
      price: 15.50,
      rating: 4.9,
      reviewCount: 64,
      cuackPoints: 30,
      model: kMockModel,
      imageUrl: _img('rockero'),
      gallery: [_img('rockero'), _img('rockero2')],
      badges: ['Top Ventas'],
      tintColorHex: '0xFFE7EEFF',
    ),
    Product(
      id: '13',
      name: 'Pato Médico Pediatra',
      descriptionShort: 'Curando patitos enfermos desde 1984.',
      descriptionFull:
          'Bata blanca, estetoscopio y una sonrisa que cura cualquier mal. '
          'El doctor del estanque.',
      series: 'Serie Profesiones',
      price: 13.75,
      rating: 4.7,
      reviewCount: 52,
      cuackPoints: 22,
      model: kMockModel,
      imageUrl: _img('medico'),
      gallery: [_img('medico'), _img('medico2')],
      badges: [],
      categoryId: 'profesiones',
      tintColorHex: '0xFFDBEAFE',
    ),
    Product(
      id: '14',
      name: 'Pato Magia Arcoíris',
      descriptionShort: 'Abracaduck, patito a la vista.',
      descriptionFull:
          'Con su varita y su chistera, este ilusionista quita y pone patos '
          'de tu colección.',
      series: 'Serie Fantasía',
      price: 13.20,
      rating: 4.8,
      reviewCount: 39,
      cuackPoints: 19,
      model: kMockModel,
      imageUrl: _img('mago'),
      gallery: [_img('mago'), _img('mago2')],
      badges: [],
      categoryId: 'fantasia',
      tintColorHex: '0xFFFBCFE8',
    ),
    Product(
      id: '16',
      name: 'Pato Dino T-Rex',
      descriptionShort: 'El rey del baño jurásico.',
      descriptionFull:
          'Con sus bracitos diminutos y su rugido fingido, este dinosaurio '
          'de goma no muerde. Casi.',
      series: 'Serie Dinosaurios',
      price: 14.49,
      rating: 4.8,
      reviewCount: 67,
      cuackPoints: 21,
      model: kMockModel,
      imageUrl: _img('dino'),
      gallery: [_img('dino'), _img('dino2')],
      badges: ['¡Nuevo!'],
      tintColorHex: '0xFFDCFCE7',
    ),
    Product(
      id: '17',
      name: 'Pato Cuackma Flamenco',
      descriptionShort: 'Salsa, candela y pico rosado.',
      descriptionFull:
          'De chistera flamenca y ole. Un patito con mucho arte y más '
          'pico.',
      series: 'Serie Mundo',
      price: 12.90,
      rating: 4.7,
      reviewCount: 31,
      cuackPoints: 17,
      model: kMockModel,
      imageUrl: _img('flamenco'),
      gallery: [_img('flamenco'), _img('flamenco2')],
      badges: [],
      tintColorHex: '0xFFFBCFE8',
    ),
    Product(
      id: '18',
      name: 'Pato Edición Oro',
      descriptionShort: '18 quilates de puro lujo acuático.',
      descriptionFull:
          'Bañado en un acabado dorado de edición limitada. La pieza más '
          'exclusiva del estanque.',
      series: 'Edición Oro',
      price: 49.99,
      originalPrice: 59.99,
      rating: 5.0,
      reviewCount: 210,
      cuackPoints: 80,
      model: kMockModel,
      imageUrl: _img('oro'),
      gallery: [_img('oro'), _img('oro2')],
      badges: ['Edición Limitada', 'Top Ventas'],
      categoryId: 'oro',
      tintColorHex: '0xFFFEF08A',
    ),
  ]);

  /// Lista curada de "Amor Patónico". En el mock replica lo que devuelve el
  /// servidor cuando el panel ya ha curado la lista.
  static final List<Product> favoritos = List.unmodifiable([
    for (final product in fullCatalog)
      if (const {'9', '11', '18'}.contains(product.id)) product,
  ]);

  static final List<NewsArticle> cuackticias = [
    NewsArticle(
      id: 'n1',
      title: 'DuckCon 2025: La convención pato del año',
      excerpt:
          'Miles de coleccionistas se reunieron en la laguna central para '
          'intercambiar piezas, rarezas y secretos de colección.',
      category: 'Eventos',
      imageUrl: _img('duckcon'),
      date: '12 May 2025',
    ),
    NewsArticle(
      id: 'n2',
      title: 'Nueva serie: Mitología griega',
      excerpt:
          'Zeus, Poseidón y Hércules llegan al estanque. Descubre la colección '
          'que está conquistando a todos los coleccionistas.',
      category: 'Lanzamientos',
      imageUrl: _img('mitologia'),
      date: '03 May 2025',
    ),
    NewsArticle(
      id: 'n3',
      title: 'Adopta un Cuack: nuestra iniciativa social',
      excerpt:
          'Por cada patito de la serie solidaria, donamos uno a hospitales '
          'infantiles. Juntos hacemos el mundo más cuack.',
      category: 'Comunidad',
      imageUrl: _img('adopta'),
      date: '22 Abr 2025',
    ),
  ];

  static const List<SearchFilter> searchFilters = [
    SearchFilter(id: 'todos', label: 'Todos'),
    SearchFilter(id: 'clasicos', label: 'Clásicos'),
    SearchFilter(id: 'profesiones', label: 'Profesiones'),
    SearchFilter(id: 'fantasia', label: 'Fantasía'),
    SearchFilter(id: 'cine', label: 'Cine & Series'),
    SearchFilter(id: 'oro', label: 'Edición Oro'),
  ];

  static const List<ProductFeature> debuggerFeatures = [
    ProductFeature(label: 'Sin BPA', icon: 'verified'),
    ProductFeature(label: '100% Hermético', icon: 'shield'),
    ProductFeature(label: 'Aroma Vainilla Suave', icon: 'spa'),
    ProductFeature(label: 'Sonido Cuack Relajante', icon: 'volume_up'),
  ];

  static const List<ProductSpec> debuggerSpecs = [
    ProductSpec(label: 'Dimensiones', value: '8.5 x 7.5 x 9 cm'),
    ProductSpec(label: 'Peso', value: '92 g'),
    ProductSpec(label: 'Técnica de sellado', value: 'Termosellado doble capa'),
    ProductSpec(label: 'Certificaciones', value: 'CE · ASTM F963'),
  ];

  static const List<String> debuggerCare = [
    'Limpia con agua tibia y un paño de microfibra.',
    'Evita la exposición prolongada al sol directo.',
    'No uses productos químicos abrasivos.',
    'Secado natural tras cada uso.',
  ];

  static const List<Review> debuggerReviews = [
    Review(
      author: 'DevLuna',
      rating: 5.0,
      comment: 'Salvó mi deploy de viernes por la tarde. Lo juro.',
    ),
    Review(
      author: 'PatoMaster',
      rating: 5.0,
      comment: 'Calidad de goma excelente y el aroma a vainilla es un plus.',
    ),
    Review(
      author: 'ColeccionistaAnon',
      rating: 4.8,
      comment: 'El serial 042/500 encaja perfecto con mi colección.',
    ),
  ];

  static const UserProfile _guest = UserProfile(
    name: 'Invitado',
    email: '',
    level: 'G0',
    levelLabel: 'Patito Recién Nacido',
    ducksInHome: 0,
    cuacksClub: 0,
    ordersMade: 0,
    isAuthenticated: false,
  );

  static const UserProfile _socio = UserProfile(
    name: 'Lucas Duckman',
    email: 'lucas@cuackdra.club',
    level: 'Nivel 3',
    levelLabel: 'Pato Maestro',
    ducksInHome: 14,
    cuacksClub: 450,
    ordersMade: 3,
    isAuthenticated: true,
  );

  static const LoyaltyCardDomain _loyalty = LoyaltyCardDomain(
    cuacksAvailable: 450,
    cuacksTarget: 600,
    rewardName: 'Pato Neon Astronauta',
  );

  static const List<OrderDomain> _orders = [
    OrderDomain(
      id: 'ORD-8821',
      title: 'Pato Cuackma Flamenco',
      status: 'En Camino',
      inTransit: true,
      eta: 'Llega mañana',
    ),
    OrderDomain(
      id: 'ORD-8834',
      title: 'Pato Clásico Cuack',
      status: 'Entregado',
      inTransit: false,
      eta: 'Entregado',
    ),
    OrderDomain(
      id: 'ORD-8840',
      title: 'Pato Gamer RGB',
      status: 'Preparando',
      inTransit: false,
      eta: 'En preparación',
    ),
  ];

  static ProfileContentDomain profileFor({required bool authenticated}) =>
      ProfileContentDomain(
        user: authenticated ? _socio : _guest,
        loyalty: _loyalty,
        orders: _orders,
        cartItems: 2,
        wishlistCount: 6,
      );

  static HomeContentDomain get home => HomeContentDomain(
    novedades: novedades,
    masVendidos: masVendidos,
    favoritos: favoritos,
    cuackticias: cuackticias,
  );

  static SearchContentDomain get search =>
      SearchContentDomain(filters: searchFilters, results: fullCatalog);

  static PdpContentDomain pdpFor(Product product) => PdpContentDomain(
    product: product,
    features: debuggerFeatures,
    specs: debuggerSpecs,
    careTips: debuggerCare,
    reviews: debuggerReviews,
  );

  static Product? productById(String id) {
    for (final p in fullCatalog) {
      if (p.id == id) return p;
    }
    for (final p in novedades) {
      if (p.id == id) return p;
    }
    for (final p in masVendidos) {
      if (p.id == id) return p;
    }
    return null;
  }
}
