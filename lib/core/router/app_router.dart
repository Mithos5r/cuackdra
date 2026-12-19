import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../domain/order_domain.dart';
import '../../presentation/main_screen.dart';
import '../../presentation/pdp/pdp_content.dart';
import '../../presentation/search/search_content.dart';
import '../../presentation/home/home_content.dart';
import '../../presentation/profile/profile_content.dart';
import '../../presentation/profile/reset_password_content.dart';
import '../../presentation/change_password/change_password_content.dart';
import '../../presentation/auth/auth_content.dart';
import '../../presentation/auth/riverpod/auth_provider.dart' show AuthMode;
import '../../presentation/auth/verify_code_content.dart';
import '../../presentation/profile/profile_data_content.dart';
import '../../presentation/orders/orders_content.dart';
import '../../presentation/order_detail/order_detail_content.dart';
import '../../presentation/cart/cart_content.dart';
import '../../presentation/favorites/favorites_content.dart';
import '../../presentation/checkout/checkout_content.dart';
import '../../presentation/checkout/checkout_confirmation_content.dart';

abstract final class AppRoutes {
  static const String home = '/home';
  static const String search = '/search';
  static const String profile = '/profile';
  static const String pdp = '/product/:productId';
  static const String resetPassword = '/reset-password';
  static const String changePassword = '/change-password';
  static const String auth = '/auth';
  static const String verifyCode = '/verify-code';
  static const String profileData = '/profile-data';
  static const String orders = '/orders';
  static const String orderDetailRoute = '/orders/:orderId';
  static const String cart = '/cart';
  static const String favorites = '/favorites';
  static const String checkout = '/checkout';
  static const String checkoutConfirmation = '/checkout/confirmation';

  static String product(String id) => '/product/$id';
  static String orderDetail(int id) => '/orders/$id';

  /// Rutas exactas donde se muestra el acceso rápido al carrito. Cualquier
  /// ruta que no esté en esta lista ni en [cartFabPathPrefixes] lo oculta
  /// (carrito, checkout, confirmación, perfil y rutas de autenticación).
  static const Set<String> cartFabRoutes = {home, search, favorites, orders};

  /// Prefijos de las rutas con parámetros donde también se muestra el acceso
  /// rápido al carrito: detalle de producto y detalle de pedido.
  static const List<String> cartFabPathPrefixes = <String>[
    '/product/',
    '/orders/',
  ];

  /// Indica si [path] pertenece a las rutas donde debe verse el botón de
  /// carrito. La decisión es declarativa y depende solo de la ruta, nunca del
  /// historial de navegación.
  static bool showsCartFab(String path) {
    if (cartFabRoutes.contains(path)) return true;
    return cartFabPathPrefixes.any(path.startsWith);
  }

  /// Las rutas de pestañas tienen barra inferior, así que el botón de carrito
  /// se separa más del borde inferior para no solaparse con ella.
  static bool isCartFabTabRoute(String path) => path == home || path == search;
}

/// Ruta activa de la app. La sincroniza [AppRouter.syncRoutePath] con cada
/// navegación (declarativa o imperativa) para que quien la escuche, como el
/// acceso rápido al carrito, no dependa del historial.
final ValueNotifier<String> currentRoutePath = ValueNotifier<String>(
  AppRoutes.home,
);

/// Origen desde que se abre "Mis Pedidos": condiciona el comportamiento del
/// botón atrás (desde la confirmación de compra vuelve al inicio).
enum OrdersOrigin { regular, fromCheckout }

/// Transición por defecto de las rutas empujadas: desliza la página desde la
/// derecha (right-to-left), consistente en todas las plataformas.
Page<T> _slidePage<T>(Widget child) {
  return CustomTransitionPage<T>(
    child: child,
    transitionDuration: const Duration(milliseconds: 300),
    reverseTransitionDuration: const Duration(milliseconds: 250),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      // Con "reducir movimiento" el destino aparece sin deslizar ni fundirse.
      if (MediaQuery.disableAnimationsOf(context)) return child;
      final curved = CurvedAnimation(
        parent: animation,
        curve: Curves.easeOutCubic,
        reverseCurve: Curves.easeInCubic,
      );
      return SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(1, 0),
          end: Offset.zero,
        ).animate(curved),
        child: FadeTransition(opacity: curved, child: child),
      );
    },
  );
}

class AppRouter {
  AppRouter._();

  /// Ruta realmente activa, incluidas las navegaciones imperativas
  /// (`push`/`pop`).
  ///
  /// No se puede leer de `currentConfiguration.uri`: `RouteMatchList.uri`
  /// excluye a propósito los `ImperativeRouteMatch`, así que se quedaría
  /// clavado en la ruta desde la que se empujó. Hay que caminar por las
  /// coincidencias (atravesando las ramas del shell) hasta la hoja.
  static String get activeLocation {
    final configuration = router.routerDelegate.currentConfiguration;
    if (configuration.matches.isEmpty) return AppRoutes.home;
    RouteMatchBase match = configuration.matches.last;
    while (match is ShellRouteMatch) {
      if (match.matches.isEmpty) break;
      match = match.matches.last;
    }
    return match.matchedLocation;
  }

  /// Publica [activeLocation] en [currentRoutePath]. El delegate del router
  /// notifica en toda navegación, así que basta con engancharlo a él.
  static void syncRoutePath() {
    final path = activeLocation;
    if (path == currentRoutePath.value) return;
    currentRoutePath.value = path;
  }

  static final GoRouter router = GoRouter(
    initialLocation: AppRoutes.home,
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return MainScreen(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.home,
                pageBuilder: (context, state) =>
                    const NoTransitionPage(child: HomeContent()),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.search,
                pageBuilder: (context, state) =>
                    const NoTransitionPage(child: SearchContent()),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.profile,
                pageBuilder: (context, state) =>
                    const NoTransitionPage(child: ProfileContent()),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: AppRoutes.pdp,
        pageBuilder: (context, state) {
          final productId = state.pathParameters['productId'] ?? '';
          return _slidePage(PdpContent(productId: productId));
        },
      ),
      GoRoute(
        path: AppRoutes.resetPassword,
        pageBuilder: (context, state) =>
            _slidePage(const ResetPasswordContent()),
      ),
      GoRoute(
        path: AppRoutes.changePassword,
        pageBuilder: (context, state) =>
            _slidePage(const ChangePasswordContent()),
      ),
      GoRoute(
        path: AppRoutes.auth,
        pageBuilder: (context, state) {
          final initialMode = state.extra is AuthMode
              ? state.extra as AuthMode
              : AuthMode.login;
          return _slidePage(AuthContent(initialMode: initialMode));
        },
      ),
      GoRoute(
        path: AppRoutes.verifyCode,
        pageBuilder: (context, state) {
          final email = state.uri.queryParameters['email'] ?? '';
          return _slidePage(VerifyCodeContent(email: email));
        },
      ),
      GoRoute(
        path: AppRoutes.profileData,
        pageBuilder: (context, state) => _slidePage(const ProfileDataContent()),
      ),
      GoRoute(
        path: AppRoutes.orders,
        pageBuilder: (context, state) {
          final origin = state.extra is OrdersOrigin
              ? state.extra as OrdersOrigin
              : OrdersOrigin.regular;
          return _slidePage(OrdersContent(origin: origin));
        },
      ),
      GoRoute(
        path: AppRoutes.orderDetailRoute,
        pageBuilder: (context, state) {
          final orderId =
              int.tryParse(state.pathParameters['orderId'] ?? '') ?? -1;
          return _slidePage(OrderDetailContent(orderId: orderId));
        },
      ),
      GoRoute(
        path: AppRoutes.cart,
        pageBuilder: (context, state) => _slidePage(const CartContent()),
      ),
      GoRoute(
        path: AppRoutes.favorites,
        pageBuilder: (context, state) => _slidePage(const FavoritesContent()),
      ),
      GoRoute(
        path: AppRoutes.checkout,
        pageBuilder: (context, state) => _slidePage(const CheckoutContent()),
      ),
      GoRoute(
        path: AppRoutes.checkoutConfirmation,
        pageBuilder: (context, state) {
          final order = state.extra is OrderDetailDomain
              ? state.extra as OrderDetailDomain
              : null;
          return _slidePage(CheckoutConfirmationContent(order: order));
        },
      ),
    ],
  );
}
