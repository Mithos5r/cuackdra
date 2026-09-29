import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_sign_in/google_sign_in.dart';

import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'data/repositories/app_repository.dart';
import 'data/repositories/remote/remote_repository.dart';
import 'firebase_options.dart';
import 'l10n/app_localizations.dart';
import 'presentation/cart/riverpod/cart_provider.dart';
import 'presentation/commons/providers/favorites_provider.dart';
import 'presentation/commons/providers/store_events_sync_provider.dart';
import 'presentation/orders/riverpod/orders_provider.dart';
import 'presentation/profile/riverpod/profile_provider.dart';

const _googleServerClientId = String.fromEnvironment(
  'GOOGLE_SERVER_CLIENT_ID',
  defaultValue: '1002867516457-23nve1o9de3n68f6sj0cb7q7v9fe8d04.apps.googleusercontent.com',
);

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  final signIn = GoogleSignIn.instance;
  if (kIsWeb) {
    await signIn.initialize(clientId: _googleServerClientId);
  } else {
    await signIn.initialize(serverClientId: _googleServerClientId);
  }

  const useMocks = bool.fromEnvironment('MOCK', defaultValue: true);
  final overrides = <Override>[];
  if (!useMocks) {
    final repository = await RemoteAppRepository.initialize();
    overrides.add(appRepositoryProvider.overrideWithValue(repository));
  }

  runApp(CuackdraApp(overrides: overrides));
}

class CuackdraApp extends StatelessWidget {
  final List<Override> overrides;

  const CuackdraApp({super.key, this.overrides = const []});

  @override
  Widget build(BuildContext context) {
    return ProviderScope(overrides: overrides, child: const _CuackdraAppView());
  }
}

class _CuackdraAppView extends ConsumerWidget {
  const _CuackdraAppView();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Mantén el estado de sesión sincronizado con la capa de datos (mock o
    // session manager del servidor).
    ref.watch(_authSyncProvider);
    // Suscribe los eventos en vivo del almacén: invalidan los providers cuyos
    // datos hayan cambiado en el servidor (catálogo, favoritos, pedidos).
    ref.watch(storeEventsSyncProvider);

    return MaterialApp.router(
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      routerConfig: AppRouter.router,
      locale: const Locale('es'),
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      builder: (context, child) => _CartFabLayer(child: child!),
    );
  }
}

/// Capa global que superpone el FAB de acceso rápido al carrito en la parte
/// inferior derecha. Solo se muestra en las rutas de navegación del catálogo
/// (home, search, favoritos, PDP, pedidos y detalle de pedido).
///
/// Vive en un [Overlay] propio para pintarse por encima de los snackbars y
/// diálogos de la app. La entrada se inserta una única vez y su contenido se
/// decide en el builder a partir de [currentRoutePath], de modo que la
/// visibilidad depende solo de la ruta activa y no del historial de navegación.
class _CartFabLayer extends StatefulWidget {
  final Widget child;

  const _CartFabLayer({required this.child});

  @override
  State<_CartFabLayer> createState() => _CartFabLayerState();
}

class _CartFabLayerState extends State<_CartFabLayer> {
  final _overlayKey = GlobalKey<OverlayState>();
  OverlayEntry? _fabEntry;

  @override
  void initState() {
    super.initState();
    AppRouter.router.routerDelegate.addListener(AppRouter.syncRoutePath);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      AppRouter.syncRoutePath();
      final overlay = _overlayKey.currentState;
      if (overlay == null) return;
      _fabEntry = _createFabEntry();
      overlay.insert(_fabEntry!);
    });
  }

  OverlayEntry _createFabEntry() {
    return OverlayEntry(
      builder: (context) => ValueListenableBuilder<String>(
        valueListenable: currentRoutePath,
        builder: (context, path, _) {
          if (!AppRoutes.showsCartFab(path)) return const SizedBox.shrink();
          return Align(
            alignment: Alignment.bottomRight,
            child: Padding(
              padding: EdgeInsets.only(
                right: 16,
                bottom: AppRoutes.isCartFabTabRoute(path) ? 88 : 24,
              ),
              child: FloatingActionButton.small(
                heroTag: 'cart-fab',
                tooltip: AppLocalizations.of(context).cartFabTooltip,
                onPressed: () => AppRouter.router.push(AppRoutes.cart),
                child: const Icon(Icons.shopping_cart_outlined),
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  void dispose() {
    AppRouter.router.routerDelegate.removeListener(AppRouter.syncRoutePath);
    _fabEntry?.remove();
    _fabEntry = null;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Overlay(
      key: _overlayKey,
      initialEntries: [OverlayEntry(builder: (_) => widget.child)],
    );
  }
}

/// Escucha los cambios de sesión de la capa de datos y los proyecta sobre
/// `isAuthenticatedProvider`, recargando además los catálogos derivados de la
/// sesión (carrito, favoritos, pedidos y perfil) para que no queden obsoletos
/// tras un login/logout.
final _authSyncProvider = Provider<bool>((ref) {
  final repository = ref.watch(appRepositoryProvider);
  final subscription = repository.authStateChanges.listen((authenticated) {
    ref.read(isAuthenticatedProvider.notifier).state = authenticated;
    ref.invalidate(cartViewProvider);
    ref.invalidate(favoriteProductIdsProvider);
    ref.invalidate(ordersAllProvider);
    ref.invalidate(profileContentProvider);
  });
  ref.onDispose(subscription.cancel);
  return true;
});
