import 'package:serverpod/server.dart';
import 'package:uuid/uuid.dart';

import '../generated/protocol.dart';

/// Returns the [ServerUser] for the currently authenticated session.
/// If no [ServerUser] exists yet, one is created with default values.
/// Throws [CuackServerException] if the user is not signed in.
Future<ServerUser> getServerUser(Session session) async {
  if (!session.isUserSignedIn) {
    throw CuackServerException(code: 'authRequired');
  }
  final authUserId = UuidValue.fromString(
    session.authenticated!.userIdentifier,
  );

  var user = await ServerUser.db.findFirstRow(
    session,
    where: (t) => t.authUserId.equals(authUserId),
  );
  user ??= await ServerUser.db.insertRow(
    session,
    ServerUser(
      authUserId: authUserId,
      level: 'G0',
      levelLabel: 'Patito Recién Nacido',
      ducksInHome: 0,
      cuacksClub: 0,
      ordersMade: 0,
    ),
  );
  return user;
}

/// Returns the [Cart] (1:1) for the given [ServerUser], creating it if it does
/// not exist yet.
Future<Cart> ensureCartFor(Session session, ServerUser user) async {
  var cart = await Cart.db.findFirstRow(
    session,
    where: (t) => t.serverUserId.equals(user.id),
  );
  cart ??= await Cart.db.insertRow(
    session,
    Cart(serverUserId: user.id!),
  );
  return cart;
}
