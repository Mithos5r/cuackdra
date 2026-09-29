/// Se lanza cuando una operación que requiere sesión se ejecuta sin sesión
/// activa (p. ej. la sesión del servidor expiró). Las vistas lo distinguen del
/// error genérico de red para invitar a iniciar sesión.
class SessionRequiredException implements Exception {
  const SessionRequiredException();

  @override
  String toString() => 'SessionRequiredException: se requiere sesión.';
}
