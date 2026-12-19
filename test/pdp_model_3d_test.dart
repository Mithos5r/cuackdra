import 'package:cuackdra_ecommerce/data/mock_data.dart';
import 'package:cuackdra_ecommerce/domain/pdp_domain.dart';
import 'package:cuackdra_ecommerce/domain/product.dart';
import 'package:cuackdra_ecommerce/l10n/app_localizations.dart';
import 'package:cuackdra_ecommerce/l10n/app_localizations_delegates.dart';
import 'package:cuackdra_ecommerce/presentation/pdp/section/widgets/pdp_hero_sliver.dart';
import 'package:cuackdra_ecommerce/presentation/commons/widgets/cuackdra_image.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

PdpContentDomain _domain(Product product) => PdpContentDomain(
  product: product,
  features: const [],
  specs: const [],
  careTips: const [],
  reviews: const [],
);

Product _pato({ModelSource? model, bool autoRotate = false}) => Product(
  id: '1',
  name: 'Pato de prueba',
  descriptionShort: 'corto',
  descriptionFull: 'largo',
  series: 'Serie',
  price: 19.99,
  rating: 4.5,
  reviewCount: 10,
  cuackPoints: 20,
  imageUrl: 'https://example.test/pato.png',
  gallery: const [],
  badges: const [],
  model: model,
  modelAutoRotate: autoRotate,
);

/// Monta el hero. Devuelve cuántos toques registered el hero, para comprobar
/// que sin modelo no captura el gesto.
Future<int> _mountHero(
  WidgetTester tester, {
  required Product product,
  void Function()? onTap,
}) async {
  await tester.pumpWidget(
    ProviderScope(
      child: MaterialApp(
        // Los mismos delegates que main.dart: montar solo el de Material
        // deja el locale 'es' a medias y ensucia el test con warnings.
        localizationsDelegates: appLocalizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: CustomScrollView(
            slivers: [
              PdpHeroSliver(
                domain: _domain(product),
                onOpenViewer: () => onTap?.call(),
              ),
            ],
          ),
        ),
      ),
    ),
  );
  return 0;
}

/// El texto del badge sale de l10n, así que se pregunta a la app en vez de
/// escribirlo a mano: cambiar el copy no debería romper este test.
String _badgeLabel(WidgetTester tester) =>
    AppLocalizations.of(tester.element(find.byType(PdpHeroSliver))).viewer360Label;

void main() {
  group('PdpHeroSliver', () {
    testWidgets('con modelo ofrece el badge de 360° y abre el visor', (
      tester,
    ) async {
      var taps = 0;
      await _mountHero(
        tester,
        product: _pato(model: const UrlModelSource('https://x.test/m.fsceneb')),
        onTap: () => taps++,
      );

      expect(find.text(_badgeLabel(tester)), findsOneWidget);

      await tester.tap(find.byType(CuackdraImage));
      await tester.pump();
      expect(taps, 1);
    });

    testWidgets('sin modelo no hay badge ni gesto que hacer nada', (
      tester,
    ) async {
      var taps = 0;
      await _mountHero(tester, product: _pato(), onTap: () => taps++);

      expect(find.text(_badgeLabel(tester)), findsNothing);

      await tester.tap(find.byType(CuackdraImage));
      await tester.pump();
      expect(
        taps,
        0,
        reason: 'un tap que no abre nada se siente como una app rota',
      );
    });

    testWidgets('el modelo del mock también ofrece 3D', (tester) async {
      await _mountHero(tester, product: _pato(model: kMockModel));
      expect(find.text(_badgeLabel(tester)), findsOneWidget);
    });
  });

  group('ModelSource', () {
    test('el catálogo del mock lleva modelo, para que la demo tenga 3D', () {
      for (final product in MockData.fullCatalog) {
        expect(product.model, isNotNull, reason: 'pato ${product.id} sin 3D');
      }
      expect(MockData.fullCatalog.first.model, isA<AssetModelSource>());
    });

    test('los productos del mock no giran solos por defecto', () {
      for (final product in MockData.fullCatalog) {
        expect(product.modelAutoRotate, isNot(true));
      }
    });

    test('un pato real sin modelo no inventa uno', () {
      final product = _pato();
      expect(product.model, isNull);
    });
  });
}
