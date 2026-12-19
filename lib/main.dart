import 'dart:async';
import 'dart:developer' as developer;

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart' show kDebugMode, kIsWeb;
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_sign_in/google_sign_in.dart';

import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/motion.dart';
import 'data/repositories/app_repository.dart';
import 'data/repositories/remote/remote_repository.dart';
import 'firebase_options.dart';
import 'l10n/app_localizations.dart';
import 'l10n/app_localizations_delegates.dart';
import 'presentation/cart/riverpod/cart_provider.dart';
import 'presentation/commons/providers/favorites_provider.dart';
import 'presentation/commons/providers/store_events_sync_provider.dart';
import 'presentation/orders/riverpod/orders_provider.dart';
import 'presentation/profile/riverpod/profile_provider.dart';

const _googleServerClientId = String.fromEnvironment('GOOGLE_SERVER_CLIENT_ID');

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runZonedGuarded(() => runApp(const CuackdraBootstrap()), (error, stack) {
    developer.log(
      'Unhandled error in Cuackdra',
      name: 'cuackdra.bootstrap',
      error: error,
      stackTrace: stack,
    );
  });
}

/// Raíz de la aplicación: inicializa Firebase, Google Sign-In y el repositorio
/// antes de montar [CuackdraApp]. Cualquier fallo se muestra con un botón de
/// reintento en lugar de dejar una pantalla blanca permanentemente.
class CuackdraBootstrap extends StatefulWidget {
  const CuackdraBootstrap({super.key});

  @override
  State<CuackdraBootstrap> createState() => _CuackdraBootstrapState();
}

class _CuackdraBootstrapState extends State<CuackdraBootstrap> {
  List<Override>? _overrides;
  Object? _error;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _bootstrap();
  }

  Future<void> _bootstrap() async {
    if (mounted) {
      setState(() {
        _loading = true;
        _error = null;
      });
    }
    try {
      final overrides = await _initializeServices();
      if (!mounted) return;
      setState(() {
        _overrides = overrides;
        _loading = false;
      });
    } catch (error, stack) {
      developer.log(
        'Bootstrap failed',
        name: 'cuackdra.bootstrap',
        error: error,
        stackTrace: stack,
      );
      if (!mounted) return;
      setState(() {
        _error = error;
        _loading = false;
      });
    }
  }

  Future<List<Override>> _initializeServices() async {
    // En release los mocks están prohibidos: una build sin configurar debe
    // hablar con el servidor real, no arrancar con datos y auth falsos.
    const useMocks = bool.fromEnvironment('MOCK', defaultValue: kDebugMode);
    if (!kDebugMode && useMocks) {
      throw StateError(
        'MOCK=true no está permitido en builds release/profile. '
        'Compila con --dart-define=MOCK=false.',
      );
    }

    final overrides = <Override>[];
    if (useMocks) return overrides;

    if (Firebase.apps.isEmpty) {
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );
    }
    final signIn = GoogleSignIn.instance;
    if (kIsWeb) {
      if (_googleServerClientId.isEmpty) {
        throw StateError(
          'Falta --dart-define=GOOGLE_SERVER_CLIENT_ID=<client_id> para '
          'inicializar Google Sign-In en web.',
        );
      }
      await signIn.initialize(clientId: _googleServerClientId);
    } else {
      await signIn.initialize(
        serverClientId: _googleServerClientId.isEmpty
            ? null
            : _googleServerClientId,
      );
    }

    final repository = await RemoteAppRepository.initialize();
    overrides.add(appRepositoryProvider.overrideWithValue(repository));
    return overrides;
  }

  @override
  Widget build(BuildContext context) {
    final overrides = _overrides;
    if (overrides != null) return CuackdraApp(overrides: overrides);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      locale: const Locale('es'),
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: appLocalizationsDelegates,
      home: _loading
          ? const _BootstrapLoadingScreen()
          : _BootstrapErrorScreen(error: _error, onRetry: _bootstrap),
    );
  }
}

class _BootstrapLoadingScreen extends StatelessWidget {
  const _BootstrapLoadingScreen();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('🦆', style: TextStyle(fontSize: 56)),
            SizedBox(height: 16),
            CircularProgressIndicator(),
          ],
        ),
      ),
    );
  }
}

class _BootstrapErrorScreen extends StatelessWidget {
  const _BootstrapErrorScreen({required this.error, required this.onRetry});

  final Object? error;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.cloud_off, size: 56),
                const SizedBox(height: 16),
                Text(
                  l10n.bootstrapErrorTitle,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.headlineSmall,
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.bootstrapErrorBody,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium,
                ),
                if (kDebugMode && error != null) ...[
                  const SizedBox(height: 12),
                  Text(
                    '$error',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodySmall,
                  ),
                ],
                const SizedBox(height: 20),
                FilledButton.icon(
                  onPressed: onRetry,
                  icon: const Icon(Icons.refresh),
                  label: Text(l10n.retry),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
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
      localizationsDelegates: appLocalizationsDelegates,
      builder: (context, child) => _RealtimeConnectionBanner(
        child: _CartFabLayer(child: child!),
      ),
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

/// Muestra una franja discreta cuando se pierde la conexión en tiempo real con
/// el almacén, para que el usuario sepa que los datos pueden quedar obsoletos
/// mientras la app reintenta reconectar sola.
class _RealtimeConnectionBanner extends ConsumerWidget {
  final Widget child;

  const _RealtimeConnectionBanner({required this.child});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final connection = ref.watch(storeEventsSyncProvider);
    final showBanner = connection == StoreEventsConnection.disconnected;
    return Column(
      children: [
        Expanded(child: child),
        AnimatedSize(
          duration: appMotionDuration(context, const Duration(milliseconds: 180)),
          curve: Curves.easeOut,
          child: showBanner
              ? Material(
                  color: const Color(0xFF8A4B00),
                  child: SafeArea(
                    top: false,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.wifi_off_rounded,
                            size: 16,
                            color: Colors.white,
                          ),
                          const SizedBox(width: 8),
                          const Expanded(
                            child: Text(
                              'Sin conexión en tiempo real. Reintentando…',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                )
              : const SizedBox.shrink(),
        ),
      ],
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
