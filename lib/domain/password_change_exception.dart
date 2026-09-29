/// Posibles causas de fallo al cambiar la contraseña. Normaliza los errores
/// del repositorio (mock lanza un EstadoError; el servidor lanza excepciones
/// tipadas de `cuackdra_client`) para que la capa de presentación los muestre
/// de forma consistente.
enum PasswordChangeError {
  invalidCurrentPassword,
  policy,
  tooManyAttempts,
  unknown,
}

class PasswordChangeException implements Exception {
  final PasswordChangeError reason;

  const PasswordChangeException(this.reason);

  @override
  String toString() => 'PasswordChangeException($reason)';
}
