import 'package:serverpod/server.dart';
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart';

import '../generated/protocol.dart';
import '../shared/server_user_utils.dart';

/// Returns the aggregated profile view for the authenticated user.
class ProfileEndpoint extends Endpoint {
  /// Returns the complete [Profile] for the current user.
  Future<Profile> get(Session session) async {
    final user = await getServerUser(session);
    final authUserId = session.authenticated!.authUserId;

    final userProfile = await AuthServices.instance.userProfiles
        .maybeFindUserProfileByUserId(session, authUserId);
    if (userProfile == null) {
      throw CuackServerException(code: 'profileNotFound');
    }

    final activeCount = await Order.db.count(
      session,
      where: (t) =>
          t.serverUserId.equals(user.id) &
          ~t.status.equals(OrderStatus.delivered) &
          ~t.status.equals(OrderStatus.cancelled),
    );
    final inTransit = await Order.db.count(
      session,
      where: (t) =>
          t.serverUserId.equals(user.id) &
          t.status.equals(OrderStatus.in_transit),
    );
    final cart = await Cart.db.findFirstRow(
      session,
      where: (t) => t.serverUserId.equals(user.id),
    );
    final cartItems = cart == null
        ? 0
        : (await CartItem.db.find(
            session,
            where: (t) => t.cartId.equals(cart.id),
          )).fold<int>(0, (total, item) => total + item.quantity);

    final favoriteCount = await Favorite.db.count(
      session,
      where: (t) => t.serverUserId.equals(user.id),
    );

    return Profile(
      user: ProfileUser(
        name: userProfile.userName ?? userProfile.fullName ?? 'Cuack Fan',
        email: userProfile.email ?? '',
        level: user.level,
        levelLabel: user.levelLabel,
        ducksInHome: user.ducksInHome,
        cuacksClub: user.cuacksClub,
        avatarUrl: userProfile.imageUrl?.toString(),
        ordersMade: user.ordersMade,
      ),
      loyalty: LoyaltySummary(
        cuacksAvailable: user.cuacksClub,
        cuacksTarget: 600,
        rewardName: 'Pato Neon Astronauta',
      ),
      activeOrderCount: activeCount,
      inTransitCount: inTransit,
      cartItemCount: cartItems,
      favoriteCount: favoriteCount,
    );
  }
}
