import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_sign_in/google_sign_in.dart';

import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'data/repositories/app_repository.dart';
import 'data/repositories/remote/remote_repository.dart';
import 'firebase_options.dart';
import 'l10n/app_localizations.dart';
import 'presentation/profile/riverpod/profile_provider.dart';

const _googleServerClientId = String.fromEnvironment(
  'GOOGLE_SERVER_CLIENT_ID',
  defaultValue:
      '1002867516457-23nve1o9de3n68f6sj0cb7q7v9fe8d04.apps.googleusercontent.com',
);

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await GoogleSignIn.instance.initialize(serverClientId: _googleServerClientId);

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

    return MaterialApp.router(
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      routerConfig: AppRouter.router,
      locale: const Locale('es'),
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
    );
  }
}

/// Escucha los cambios de sesión de la capa de datos y los proyecta sobre
/// `isAuthenticatedProvider`.
final _authSyncProvider = Provider<bool>((ref) {
  final repository = ref.watch(appRepositoryProvider);
  final subscription = repository.authStateChanges.listen((authenticated) {
    ref.read(isAuthenticatedProvider.notifier).state = authenticated;
  });
  ref.onDispose(subscription.cancel);
  return true;
});