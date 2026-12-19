/// Credenciales de la cuenta demo sembrada por el servidor en `admin.seed()`.
///
/// No se incluyen credenciales reales en el bundle: se inyectan en tiempo de
/// compilación con `--dart-define=DEMO_EMAIL=... --dart-define=DEMO_PASSWORD=...`
/// (solo para builds de demostración). Si faltan, el acceso "Invitado" en modo
/// real muestra un error explicativo en lugar de intentar un login con datos
/// conocidos.
abstract final class DemoAccount {
  static const String email = String.fromEnvironment('DEMO_EMAIL');
  static const String password = String.fromEnvironment('DEMO_PASSWORD');
  static const bool isConfigured = email != '' && password != '';

  static const String fullName = 'Cuack de Maspato';
  static const String userName = 'cuackdemo';
}
