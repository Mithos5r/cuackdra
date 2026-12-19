import 'package:serverpod/server.dart';

import '../generated/protocol.dart';
import '../shared/server_user_utils.dart';
import '../shared/store_channels.dart';

/// User-scoped favorites management.
class FavoritesEndpoint extends Endpoint {
  /// Returns the product IDs the current user has marked as favorite.
  Future<List<int>> getIds(Session session) async {
    final user = await getServerUser(session);
    final rows = await Favorite.db.find(
      session,
      where: (t) => t.serverUserId.equals(user.id),
    );
    return [for (final row in rows) row.productId];
  }

  /// Idempotent setter: adds [productId] when [favorite] is true, removes it
  /// otherwise. Returns `true` if the product is a favorite after the call.
  /// Repeated calls with the same value do not fail or emit duplicate events.
  Future<bool> setFavorite(
    Session session,
    int productId,
    bool favorite,
  ) async {
    final user = await getServerUser(session);
    final existing = await Favorite.db.findFirstRow(
      session,
      where: (t) =>
          t.serverUserId.equals(user.id) & t.productId.equals(productId),
    );

    if (favorite && existing == null) {
      await Favorite.db.insertRow(
        session,
        Favorite(serverUserId: user.id!, productId: productId),
      );
      await session.messages.postMessage(
        StoreChannels.user(user.id!),
        StoreUpdate(
          kind: StoreUpdateKind.favoriteChanged,
          favoriteProductId: productId.toString(),
          favoriteAdded: true,
        ),
      );
    } else if (!favorite && existing != null) {
      await Favorite.db.deleteRow(session, existing);
      await session.messages.postMessage(
        StoreChannels.user(user.id!),
        StoreUpdate(
          kind: StoreUpdateKind.favoriteChanged,
          favoriteProductId: productId.toString(),
          favoriteAdded: false,
        ),
      );
    }
    return favorite;
  }
}
