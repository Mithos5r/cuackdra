import 'package:cuackdra_client/cuackdra_client.dart' as cuackdra;
import 'package:cupertino_ui/cupertino_ui.dart' show GlobalCupertinoLocalizations;
import 'package:flutter_localizations/flutter_localizations.dart'
    hide GlobalMaterialLocalizations, GlobalCupertinoLocalizations;
import 'package:material_ui/material_ui.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:serverpod_auth_core_flutter/serverpod_auth_core_flutter.dart'
    hide UserProfile;
import 'package:serverpod_flutter/serverpod_flutter.dart';

import 'src/screens/login_screen.dart';
import 'src/screens/shell_screen.dart';

/// Console administrativa de Cuackdra (F2 del DEMO_PLAN): una app Flutter web
/// que consume `cuackdra_client` + los endpoints de staff de la F1.
class CuackdraAdminApp extends StatelessWidget {
  final cuackdra.Client client;
  final FlutterAuthSessionManager sessionManager;

  const CuackdraAdminApp({
    super.key,
    required this.client,
    required this.sessionManager,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cuackdra Admin',
      debugShowCheckedModeBanner: false,
      locale: const Locale('es'),
      supportedLocales: const [Locale('es')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFD4AF37),
          brightness: Brightness.light,
        ),
      ),
      home: _AuthGate(client: client, sessionManager: sessionManager),
    );
  }
}

/// Redirige a [LoginScreen] si no hay sesión activa, y a [ShellScreen] en
/// cuanto el session manager autentica (o restaura una sesión persistida).
class _AuthGate extends StatefulWidget {
  final cuackdra.Client client;
  final FlutterAuthSessionManager sessionManager;

  const _AuthGate({required this.client, required this.sessionManager});

  @override
  State<_AuthGate> createState() => _AuthGateState();
}

class _AuthGateState extends State<_AuthGate> {
  late final Future<void> _restoring;

  @override
  void initState() {
    super.initState();
    _restoring = _restoreSession();
  }

  /// Restaura la sesión persistida antes de decidir qué pantalla mostrar, para
  /// que recargar la consola no parpadee entre el login y la consola.
  Future<void> _restoreSession() async {
    try {
      await widget.sessionManager.initialize();
    } catch (_) {
      // Sin sesión recuperable (o sin almacenamiento seguro en web) se muestra
      // el login, que es el estado por defecto de la consola.
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<void>(
      future: _restoring,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        return ValueListenableBuilder(
          valueListenable: widget.sessionManager.authInfoListenable,
          builder: (context, authInfo, _) {
            final authenticated = widget.sessionManager.isAuthenticated;
            if (!authenticated) {
              return LoginScreen(client: widget.client);
            }
            return ShellScreen(
              client: widget.client,
              onLogout: () async {
                try {
                  await widget.client.auth.signOutDevice();
                } catch (_) {
                  // `signOutDevice` limpia la sesión local en `finally`, así
                  // que un fallo de red no debe impedir cerrar sesión.
                }
              },
            );
          },
        );
      },
    );
  }
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Carga los símbolos de fecha/divisa de `es_ES` (DateFormat, NumberFormat
  // con locale en los formatters).
  await initializeDateFormatting('es_ES');

  // `--dart-define=SERVER_URL=...`; default `localhost:8080` vía getServerUrl().
  final serverUrl = await getServerUrl();
  final client = cuackdra.Client(serverUrl);
  final sessionManager = FlutterAuthSessionManager();
  client.authSessionManager = sessionManager;
  client.connectivityMonitor = FlutterConnectivityMonitor();

  runApp(CuackdraAdminApp(client: client, sessionManager: sessionManager));
}
