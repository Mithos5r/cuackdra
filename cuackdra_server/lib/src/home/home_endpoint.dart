import 'package:serverpod/serverpod.dart' hide Order;

import '../generated/protocol.dart';
import 'home_feed_builder.dart';

/// Home feed: novedades, más vendidos, favoritos y cuackticias.
///
/// Las listas son curables desde el panel de administración. Cuando una lista
/// no está curada se sirve su lista por defecto para que la home nunca quede
/// vacía; ver [HomeFeedBuilder] para el detalle de esos valores por defecto.
class HomeEndpoint extends Endpoint {
  /// Devuelve las listas de la home respetando la curaduría del admin.
  Future<HomeFeed> feed(Session session) => HomeFeedBuilder.build(session);
}
