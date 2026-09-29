/// Canales de Message Central usados por la aplicación. Nombres estables; no
/// editar sin regenerar el cliente.
abstract final class StoreChannels {
  /// Público: cambios de catálogo (cualquier cliente, incluso sin sesión).
  static const catalog = 'cuack_catalog';

  /// Staff (solo admins): pedidos y catálogo.
  static const staff = 'cuack_staff';

  /// Por usuario: `cuack_user_<serverUserId>`.
  static String user(int serverUserId) => 'cuack_user_$serverUserId';
}
