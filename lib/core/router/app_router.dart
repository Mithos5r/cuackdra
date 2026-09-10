import 'package:go_router/go_router.dart';

import '../../presentation/main_screen.dart';
import '../../presentation/pdp/pdp_content.dart';
import '../../presentation/search/search_content.dart';
import '../../presentation/home/home_content.dart';
import '../../presentation/profile/profile_content.dart';
import '../../presentation/profile/reset_password_content.dart';

abstract final class AppRoutes {
  static const String home = '/home';
  static const String search = '/search';
  static const String profile = '/profile';
  static const String pdp = '/product/:productId';
  static const String resetPassword = '/reset-password';

  static String product(String id) => '/product/$id';
}

class AppRouter {
  AppRouter._();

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
        builder: (context, state) {
          final productId = state.pathParameters['productId'] ?? '';
          return PdpContent(productId: productId);
        },
      ),
      GoRoute(
        path: AppRoutes.resetPassword,
        builder: (context, state) => const ResetPasswordContent(),
      ),
    ],
  );
}
