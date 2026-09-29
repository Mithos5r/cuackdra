import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../shared/admin_guard.dart';
import '../shared/server_user_utils.dart';
import '../shared/store_channels.dart';

/// Punto único para que los clientes reciban cambios del almacén en tiempo
/// real (catálogo, pedidos y favoritos). Serverpod gestiona una única conexión
/// WebSocket (Message Central) reutilizada por todos los streams del proceso.
class StoreEventsEndpoint extends Endpoint {
  /// Público: catálogo. Cualquier cliente (incluso sin sesión).
  Stream<StoreUpdate> watchCatalog(Session session) async* {
    yield* session.messages.createStream<StoreUpdate>(StoreChannels.catalog);
  }

  /// Privado del usuario actual (favoritos, pedidos propios). Requiere sesión,
  /// no es necesario ser admin.
  Stream<StoreUpdate> watchMyUpdates(Session session) async* {
    final user = await getServerUser(session);
    yield* session.messages.createStream<StoreUpdate>(
      StoreChannels.user(user.id!),
    );
  }

  /// Staff (solo admins): pedidos y cambios de catálogo. Requiere admin.
  Stream<StoreUpdate> watchStaff(Session session) async* {
    await requireAdmin(session);
    yield* session.messages.createStream<StoreUpdate>(StoreChannels.staff);
  }
}
