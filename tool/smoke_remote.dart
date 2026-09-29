// ignore_for_file: avoid_print
// Herramienta de humo (Fase 4): valida el stack real del client contra un
// servidor dev en marcha. Uso:
//   dart run tool/smoke_remote.dart
// Variables opcionales:
//   SERVER_URL  -> http://localhost:8080/  (por defecto)
//   SMOKE_LOG   -> ruta del log del servidor para leer el código de registro
//                  (por defecto /tmp/cuackdra_server.log)
//   SMOKE_PASSWORD -> credenciales para el paso autenticado.
import 'dart:async';
import 'dart:io';

import 'package:cuackdra_client/cuackdra_client.dart' as cuackdra;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart';

const _host = String.fromEnvironment(
  'SERVER_URL',
  defaultValue: 'http://localhost:8080/',
);
const _password = String.fromEnvironment(
  'SMOKE_PASSWORD',
  defaultValue: 'Smoke1234!',
);
const _logPath = String.fromEnvironment(
  'SMOKE_LOG',
  defaultValue: '/tmp/cuackdra_server.log',
);

Future<void> main() async {
  final client = cuackdra.Client(_host);
  final sessionManager = ClientAuthSessionManager(
    storage: _MemoryAuthSuccessStorage(),
  );
  client.authSessionManager = sessionManager;

  final results = <String, Object?>{};
  try {
    // 1) Público: seed, home, catálogo y búsqueda.
    final seeded = await client.admin.seed();
    results['seeded'] = seeded;

    final feed = await client.home.feed();
    results['home.novedades'] = feed.novedades.length;
    results['home.masVendidos'] = feed.masVendidos.length;
    results['home.cuackticias'] = feed.cuackticias.length;

    final debugger = await client.catalog.getProduct(9);
    if (debugger == null) throw StateError('getProduct(9) devolvió null');
    results['pdp.product'] = debugger.product.name;
    results['pdp.features'] = debugger.features.length;

    final search = await client.search.search(
      query: 'debugger',
      page: 0,
      pageSize: 10,
    );
    results['search.total'] = search.totalCount;

    // 2) Registro completo (el código se imprime en el log del servidor dev).
    //    Email único por ejecución para no chocar con cuentas ya creadas.
    final email =
        'smoke-${DateTime.now().millisecondsSinceEpoch}@cuackdra.club';
    final registerToken = await client.cuackAuth.register(
      email: email,
      password: _password,
      name: 'Smoke Duck',
    );
    results['registerToken'] = registerToken.split(':').first;

    final code = await _readCodeFromLog(email, registerToken.split(':').first);
    results['code'] = code;

    final verificationToken = await client.cuackAuth.verifyRegistrationCode(
      registerToken: registerToken,
      code: code,
    );
    await client.cuackAuth.completeRegistration(
      registerToken: registerToken,
      verificationToken: verificationToken,
    );

    // 3) Login -> sesión real con el session manager.
    final authSuccess = await client.emailIdp.login(
      email: email,
      password: _password,
    );
    await client.auth.updateSignedInUser(authSuccess);
    if (!sessionManager.isAuthenticated) {
      throw StateError('No se pudo autenticar tras el login');
    }
    results['auth.userId'] = authSuccess.authUserId.toString();

    // 4) Flujo autenticado: favoritos, carrito, pedido y perfil.
    await client.favorites.toggle(9);
    results['favorites.ids'] = await client.favorites.getIds();

    var cart = await client.cart.addItem(productId: 9, quantity: 2);
    cart = await client.cart.addItem(productId: 18, quantity: 1);
    results['cart.itemCount'] = cart.itemCount;
    results['cart.totalCents'] = cart.totalCents;

    final order = await client.order.create(
      receiverName: 'Lucas Duckman',
      shippingAddress: 'Avenida de los Nenúfares 42, 3º B',
      shippingPostalCode: '28014',
      shippingCity: 'Madrid',
      shippingPhone: '+34 654 321 987',
      paymentMethod: 'card',
      billingSameAsShipping: true,
    );
    results['order.id'] = order.order.id;
    results['order.cuacksEarned'] = order.cuacksEarned;
    results['order.receiverName'] = order.receiverName;

    final profile = await client.profile.get();
    results['profile.ordersMade'] = profile.user.ordersMade;
    results['profile.cartItemCount'] = profile.cartItemCount;

    await sessionManager.signOutDevice();
    results['signedOut'] = !sessionManager.isAuthenticated;

    // 5) Tras logout, el perfil debe rechazarse (flujo autenticado cerrado).
    try {
      await client.profile.get();
      results['profileAfterLogoutRejected'] = false;
    } catch (_) {
      results['profileAfterLogoutRejected'] = true;
    }

    print('SMOKE OK');
    results.forEach((k, v) => print('  $k: $v'));
  } catch (e, st) {
    print('SMOKE FAILED: $e');
    print(st);
    exitCode = 1;
  }
}

Future<String> _readCodeFromLog(String email, String accountRequestId) async {
  final logFile = File(_logPath);
  final marker = 'Código de registro para $email:';
  for (var attempt = 0; attempt < 60; attempt++) {
    if (logFile.existsSync()) {
      final content = logFile.readAsStringSync();
      final index = content.lastIndexOf(marker);
      if (index != -1) {
        final code = content
            .substring(index + marker.length)
            .trim()
            .split(RegExp(r'\s'))
            .first;
        if (code.isNotEmpty) return code;
      }
    }
    await Future<void>.delayed(const Duration(seconds: 1));
  }
  throw StateError('No se encontró el código en $_logPath');
}

class _MemoryAuthSuccessStorage implements ClientAuthSuccessStorage {
  AuthSuccess? _value;

  @override
  Future<AuthSuccess?> get() async => _value;

  @override
  Future<void> set(AuthSuccess? data) async {
    _value = data;
  }
}
