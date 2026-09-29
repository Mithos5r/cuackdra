import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:cuackdra_ecommerce/core/router/app_router.dart';
import 'package:cuackdra_ecommerce/data/repositories/app_repository.dart';
import 'package:cuackdra_ecommerce/data/repositories/mock_repository.dart';
import 'package:cuackdra_ecommerce/l10n/app_localizations.dart';
import 'package:cuackdra_ecommerce/main.dart';

void main() {
  setUp(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  testWidgets('Cuackdra app renders', (WidgetTester tester) async {
    await tester.pumpWidget(const CuackdraApp());
    await tester.pump();

    expect(find.byType(CuackdraApp), findsOneWidget);
  });

  group('checkout flow', () {
    Future<MockAppRepository> pumpSignedInApp(WidgetTester tester) async {
      final repo = MockAppRepository();
      await repo.signInAsGuest();
      await tester.pumpWidget(
        CuackdraApp(overrides: [appRepositoryProvider.overrideWithValue(repo)]),
      );
      await tester.pump();
      AppRouter.router.go(AppRoutes.checkout);
      await tester.pumpAndSettle();
      return repo;
    }

    Future<void> fillShipping(WidgetTester tester) async {
      await tester.enterText(
        find.widgetWithText(TextField, 'Tu nombre completo'),
        'Lucas',
      );
      await tester.enterText(
        find.widgetWithText(TextField, 'Ej. Calle Mayor 12, 1ºA'),
        'R. S. Peña 2023 9º',
      );
      await tester.enterText(find.widgetWithText(TextField, '28001'), '8000');
      await tester.enterText(
        find.widgetWithText(TextField, 'Madrid'),
        'Neuquén',
      );
      await tester.enterText(
        find.widgetWithText(TextField, '+34 600 000 000'),
        '2995051234',
      );
    }

    Future<void> fillCard(WidgetTester tester) async {
      final scrollable = find.byType(Scrollable).first;
      await tester.scrollUntilVisible(
        find.widgetWithText(TextField, '4532 •••• •••• 8921'),
        200,
        scrollable: scrollable,
      );
      await tester.pumpAndSettle();
      await tester.enterText(
        find.widgetWithText(TextField, '4532 •••• •••• 8921'),
        '4532658741238962',
      );
      await tester.enterText(find.widgetWithText(TextField, 'MM/AA'), '09/28');
      await tester.enterText(find.widgetWithText(TextField, '123'), '123');
      await tester.enterText(
        find.widgetWithText(TextField, 'Nombre como aparece en la tarjeta'),
        'Lucas Duckman',
      );
    }

    testWidgets('carrito → checkout → pago → confirmación', (tester) async {
      final repo = await pumpSignedInApp(tester);

      final l10n = await AppLocalizations.delegate.load(const Locale('es'));
      expect(find.text(l10n.coAppBarTitle), findsOneWidget);
      expect(find.text('1. Dirección de Entrega'), findsOneWidget);

      await fillShipping(tester);

      await fillCard(tester);
      await tester.pumpAndSettle();

      final payButton = find.textContaining('Pagar con Tarjeta');
      await tester.ensureVisible(payButton);
      await tester.tap(payButton, warnIfMissed: false);
      await tester.pumpAndSettle();

      expect(find.text(l10n.coSuccessTitle), findsOneWidget);
      expect(find.text(l10n.coPaymentCardSuccess), findsOneWidget);

      final orders = await repo.getOrderList();
      expect(orders, hasLength(5));
      final placed = orders.first;
      expect(placed.receiverName, 'Lucas');
      expect(placed.shippingCity, 'Neuquén');
      expect(placed.paymentMethod, 'card');

      final detail = await repo.getOrderDetail(placed.id);
      expect(detail?.shippingInfo?.address, 'R. S. Peña 2023 9º');
      expect((await repo.getCartView()).items, isEmpty);
    });

    testWidgets('transferencia crea pedido reservado y muestra IBAN', (
      tester,
    ) async {
      final repo = await pumpSignedInApp(tester);
      final l10n = await AppLocalizations.delegate.load(const Locale('es'));

      await fillShipping(tester);

      final tab = find.text(l10n.coPayTransfer);
      final scrollable = find.byType(Scrollable).first;
      await tester.scrollUntilVisible(tab, 200, scrollable: scrollable);
      await tester.pumpAndSettle();
      await tester.tap(tab);
      await tester.pumpAndSettle();

      expect(find.text(l10n.coConceptPending), findsOneWidget);

      final payButton = find.text(l10n.coConfirmTransfer);
      await tester.ensureVisible(payButton);
      await tester.tap(payButton, warnIfMissed: false);
      await tester.pumpAndSettle();

      expect(find.text(l10n.coSuccessTitle), findsOneWidget);
      expect(find.text(l10n.coPaymentTransferTitle), findsOneWidget);
      expect(find.textContaining(l10n.coIbanCode), findsOneWidget);
      expect(find.textContaining('queda reservado'), findsOneWidget);
      expect(find.byIcon(Icons.content_copy), findsNWidgets(2));

      final orders = await repo.getOrderList();
      final placed = orders.first;
      expect(placed.paymentMethod, 'transfer');
    });

    testWidgets('ver pedidos desde confirmación y back va al inicio', (
      tester,
    ) async {
      await pumpSignedInApp(tester);
      final l10n = await AppLocalizations.delegate.load(const Locale('es'));

      await fillShipping(tester);
      await fillCard(tester);
      await tester.pumpAndSettle();

      final payButton = find.textContaining('Pagar con Tarjeta');
      await tester.ensureVisible(payButton);
      await tester.tap(payButton, warnIfMissed: false);
      await tester.pumpAndSettle();
      expect(find.text(l10n.coSuccessTitle), findsOneWidget);

      await tester.tap(find.text(l10n.coViewOrders));
      await tester.pumpAndSettle();
      expect(find.text(l10n.myOrders), findsWidgets);

      await tester.tap(find.byIcon(Icons.arrow_back_ios_new).first);
      await tester.pumpAndSettle();
      expect(
        AppRouter.router.routerDelegate.currentConfiguration.uri.path,
        AppRoutes.home,
      );
    });

    testWidgets('código postal solo acepta números', (tester) async {
      await pumpSignedInApp(tester);
      await tester.pumpAndSettle();

      final field = find.widgetWithText(TextField, '28001');
      await tester.enterText(field, '28A01B');
      expect(tester.widget<TextField>(field).controller?.text, '2801');
    });
  });

  group('cart FAB', () {
    Finder fab(AppLocalizations l10n) => find.byTooltip(l10n.cartFabTooltip);

    testWidgets('visible en home y oculto en perfil', (tester) async {
      AppRouter.router.go(AppRoutes.home);
      await tester.pumpWidget(const CuackdraApp());
      await tester.pumpAndSettle();
      final l10n = await AppLocalizations.delegate.load(const Locale('es'));

      expect(find.byTooltip(l10n.cartFabTooltip), findsOneWidget);

      AppRouter.router.go(AppRoutes.profile);
      await tester.pumpAndSettle();
      expect(find.byTooltip(l10n.cartFabTooltip), findsNothing);
    });

    testWidgets('oculto en carrito, checkout y confirmacion', (tester) async {
      AppRouter.router.go(AppRoutes.home);
      await tester.pumpWidget(const CuackdraApp());
      await tester.pumpAndSettle();
      final l10n = await AppLocalizations.delegate.load(const Locale('es'));

      for (final path in <String>[
        AppRoutes.cart,
        AppRoutes.checkout,
        AppRoutes.checkoutConfirmation,
      ]) {
        AppRouter.router.go(path);
        await tester.pumpAndSettle();
        expect(fab(l10n), findsNothing, reason: 'no debe verse en $path');
      }
    });

    testWidgets('visible en favoritos, pedidos, detalle y PDP', (tester) async {
      AppRouter.router.go(AppRoutes.home);
      await tester.pumpWidget(const CuackdraApp());
      await tester.pumpAndSettle();
      final l10n = await AppLocalizations.delegate.load(const Locale('es'));

      for (final path in <String>[
        AppRoutes.favorites,
        AppRoutes.orders,
        AppRoutes.product('1'),
      ]) {
        AppRouter.router.go(path);
        await tester.pumpAndSettle();
        expect(fab(l10n), findsOneWidget, reason: 'debe verse en $path');
      }
    });

    // Regresión: comprar desde el PDP empuja /cart, /checkout y la
    // confirmación. Antes el botón se quedaba pegado por todo el flujo porque
    // la ruta se leía de una fuente que no refleja las navegaciones push.
    testWidgets('se oculta al comprar desde el PDP y no reaparece', (
      tester,
    ) async {
      AppRouter.router.go(AppRoutes.product('1'));
      await tester.pumpWidget(const CuackdraApp());
      await tester.pumpAndSettle();
      final l10n = await AppLocalizations.delegate.load(const Locale('es'));

      expect(fab(l10n), findsOneWidget, reason: 'en el PDP debe verse');

      AppRouter.router.push(AppRoutes.cart);
      await tester.pumpAndSettle();
      expect(AppRouter.activeLocation, AppRoutes.cart);
      expect(fab(l10n), findsNothing, reason: 'al entrar al carrito no');

      AppRouter.router.push(AppRoutes.checkout);
      await tester.pumpAndSettle();
      expect(AppRouter.activeLocation, AppRoutes.checkout);
      expect(fab(l10n), findsNothing, reason: 'tampoco en el checkout');

      AppRouter.router.push(AppRoutes.checkoutConfirmation);
      await tester.pumpAndSettle();
      expect(AppRouter.activeLocation, AppRoutes.checkoutConfirmation);
      expect(fab(l10n), findsNothing, reason: 'ni en la confirmación');

      AppRouter.router.pop();
      await tester.pumpAndSettle();
      expect(AppRouter.activeLocation, AppRoutes.checkout);
      expect(fab(l10n), findsNothing, reason: 'sigue oculto al volver');

      AppRouter.router.go(AppRoutes.product('1'));
      await tester.pumpAndSettle();
      expect(fab(l10n), findsOneWidget, reason: 'vuelve al volver al PDP');
    });

    testWidgets('el boton lleva al carrito y alli se oculta', (tester) async {
      AppRouter.router.go(AppRoutes.home);
      await tester.pumpWidget(const CuackdraApp());
      await tester.pumpAndSettle();
      final l10n = await AppLocalizations.delegate.load(const Locale('es'));

      await tester.tap(fab(l10n));
      await tester.pumpAndSettle();

      expect(AppRouter.activeLocation, AppRoutes.cart);
      expect(fab(l10n), findsNothing);
    });

    testWidgets('oculto en la pestaña de perfil', (tester) async {
      AppRouter.router.go(AppRoutes.home);
      await tester.pumpWidget(const CuackdraApp());
      await tester.pumpAndSettle();
      final l10n = await AppLocalizations.delegate.load(const Locale('es'));

      expect(fab(l10n), findsOneWidget);

      // Cambiar de pestaña no empuja rutas: comprueba que la ruta activa se
      // resuelve bien entre las ramas del shell en cualquier orden.
      await tester.tap(find.byTooltip(l10n.tabProfile).last);
      await tester.pumpAndSettle();
      expect(AppRouter.activeLocation, AppRoutes.profile);
      expect(fab(l10n), findsNothing);

      await tester.tap(find.byTooltip(l10n.tabCatalog).last);
      await tester.pumpAndSettle();
      expect(AppRouter.activeLocation, AppRoutes.search);
      expect(fab(l10n), findsOneWidget);

      await tester.tap(find.byTooltip(l10n.tabHome).last);
      await tester.pumpAndSettle();
      expect(AppRouter.activeLocation, AppRoutes.home);
      expect(fab(l10n), findsOneWidget);
    });
  });

  group('AppRoutes.showsCartFab', () {
    test('solo en las rutas de navegacion del catalogo', () {
      for (final path in <String>[
        AppRoutes.home,
        AppRoutes.search,
        AppRoutes.favorites,
        AppRoutes.orders,
        AppRoutes.orderDetail(7),
        AppRoutes.product('42'),
      ]) {
        expect(AppRoutes.showsCartFab(path), isTrue, reason: path);
      }
    });

    test('oculto en carrito, checkout, perfil y autenticacion', () {
      for (final path in <String>[
        AppRoutes.cart,
        AppRoutes.checkout,
        AppRoutes.checkoutConfirmation,
        AppRoutes.profile,
        AppRoutes.profileData,
        AppRoutes.auth,
        AppRoutes.resetPassword,
        AppRoutes.changePassword,
        AppRoutes.verifyCode,
      ]) {
        expect(AppRoutes.showsCartFab(path), isFalse, reason: path);
      }
    });

    test('las pestañas sepagan el boton de la barra inferior', () {
      expect(AppRoutes.isCartFabTabRoute(AppRoutes.home), isTrue);
      expect(AppRoutes.isCartFabTabRoute(AppRoutes.search), isTrue);
      expect(AppRoutes.isCartFabTabRoute(AppRoutes.favorites), isFalse);
      expect(AppRoutes.isCartFabTabRoute(AppRoutes.product('1')), isFalse);
    });
  });
}
