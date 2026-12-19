/// Credenciales pendientes de verificación (token opaco; sin contraseña).
class PendingRegistration {
  final String email;
  final String name;

  const PendingRegistration({required this.email, required this.name});
}

/// Fuera del arbol de providers; solo `AuthContent` escribe y `VerifyCodeContent`
/// lee.
PendingRegistration? _pending;

void setPendingRegistration(PendingRegistration? reg) => _pending = reg;
PendingRegistration? get currentPendingRegistration => _pending;
