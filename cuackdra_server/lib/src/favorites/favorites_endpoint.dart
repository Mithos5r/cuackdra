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

  /// Adds [productId] to favorites if it is not already there, or removes it
  /// if it is. Returns `true` if the product is now a favorite after the call.
  Future<bool> toggle(Session session, int productId) async {
    final user = await getServerUser(session);
    final existing = await Favorite.db.findFirstRow(
      session,
      where: (t) =>
          t.serverUserId.equals(user.id) & t.productId.equals(productId),
    );
    if (existing == null) {
      await Favorite.db.insertRow(
        session,
        Favorite(serverUserId: user.id!, productId: productId),
      );
    } else {
      await Favorite.db.deleteRow(session, existing);
    }

    await session.messages.postMessage(
      StoreChannels.user(user.id!),
      StoreUpdate(
        kind: StoreUpdateKind.favoriteChanged,
        favoriteProductId: productId.toString(),
        favoriteAdded: existing == null,
      ),
    );

    return existing == null;
  }
}
