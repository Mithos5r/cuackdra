/// Credenciales pendientes de verificación. Las almacena `AuthContent` al
/// completar el paso 1 del registro y las consume `VerifyCodeContent` al
/// enviar la verificación o al reenviar el código.
class PendingRegistration {
  final String email;
  final String password;
  final String name;

  const PendingRegistration({
    required this.email,
    required this.password,
    required this.name,
  });
}

/// Fuera del arbol de providers; solo `AuthContent` escribe y `VerifyCodeContent`
/// lee.
PendingRegistration? _pending;

void setPendingRegistration(PendingRegistration? reg) => _pending = reg;
PendingRegistration? get currentPendingRegistration => _pending;
