import 'package:cuackdra_ecommerce/domain/pdp_domain.dart';
import 'package:cuackdra_ecommerce/domain/product.dart';
import 'package:cuackdra_ecommerce/l10n/app_localizations.dart';
import 'package:cuackdra_ecommerce/l10n/app_localizations_delegates.dart';
import 'package:cuackdra_ecommerce/presentation/pdp/section/product_info_section.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

/// Un pato creado desde el admin llega al PDP sin features, specs, consejos ni
/// reseñas. Ninguna de esas listas puede asumir que tiene al menos un elemento.
PdpContentDomain _pato({
  required List<ProductFeature> features,
  required List<ProductSpec> specs,
  required List<String> careTips,
  required List<Review> reviews,
}) {
  return PdpContentDomain(
    product: const Product(
      id: '99',
      name: 'Pato recién creado',
      series: 'Serie Nueva',
      price: 19.99,
      rating: 0,
      reviewCount: 0,
      cuackPoints: 10,
      imageUrl: 'https://example.test/pato.png',
      descriptionShort: 'Sin reseñas todavía.',
      descriptionFull: 'Un pato recién creado desde el panel.',
      gallery: [],
      badges: [],
      categoryId: '1',
    ),
    features: features,
    specs: specs,
    careTips: careTips,
    reviews: reviews,
  );
}

void main() {
  setUp(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  Future<void> pumpPdp(WidgetTester tester, PdpContentDomain domain) async {
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: appLocalizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: ProviderScope(
          child: Scaffold(
            body: SingleChildScrollView(
              child: ProductInfoSection(domain: domain),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
  }

  testWidgets('un pato sin reseñas no rompe el PDP', (tester) async {
    final l10n = await AppLocalizations.delegate.load(const Locale('es'));

    await pumpPdp(
      tester,
      _pato(
        features: const [],
        specs: const [],
        careTips: const [],
        reviews: const [],
      ),
    );

    expect(tester.takeException(), isNull);
    expect(find.text('Pato recién creado'), findsOneWidget);
    // Sin reseñas no se pinta la tarjeta de cita de la comunidad.
    expect(find.text(l10n.communityReview), findsNothing);
  });

  testWidgets('sin features no queda la franja vacía', (tester) async {
    await pumpPdp(
      tester,
      _pato(
        features: const [],
        specs: const [ProductSpec(label: 'Material', value: 'Goma')],
        careTips: const ['No mojar'],
        reviews: const [],
      ),
    );

    expect(tester.takeException(), isNull);
    // La tira horizontal de features se oculta entera, sin huecos.
    expect(find.byType(ListView), findsNothing);
  });

  testWidgets('con reseñas y features se sigue mostrando todo', (tester) async {
    final l10n = await AppLocalizations.delegate.load(const Locale('es'));

    await pumpPdp(
      tester,
      _pato(
        features: const [ProductFeature(label: 'Goma suave', icon: 'spa')],
        specs: const [ProductSpec(label: 'Material', value: 'Goma')],
        careTips: const ['No mojar'],
        reviews: const [
          Review(
            author: 'Lucas',
            rating: 5,
            comment: 'Cuack terrible, mi niño lo adoraria',
          ),
        ],
      ),
    );

    expect(tester.takeException(), isNull);
    expect(find.text(l10n.communityReview), findsOneWidget);
    expect(find.text('Goma suave'), findsOneWidget);
  });
}
