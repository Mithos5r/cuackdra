import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Home feed: latest releases, top rated and latest cuackticias.
class HomeEndpoint extends Endpoint {
  /// Returns the 4 newest products, the 4 top rated and the 3 latest news
  /// articles.
  Future<HomeFeed> feed(Session session) async {
    final novedades = await Product.db.find(
      session,
      where: (t) => t.published.equals(true),
      orderByList: (t) => [t.id.desc()],
      limit: 4,
    );
    final masVendidos = await Product.db.find(
      session,
      where: (t) => t.published.equals(true),
      orderByList: (t) => [t.ratingScore.desc()],
      limit: 4,
    );
    final cuackticias = await NewsArticle.db.find(
      session,
      orderByList: (t) => [t.date.desc()],
      limit: 3,
    );

    return HomeFeed(
      novedades: novedades,
      masVendidos: masVendidos,
      cuackticias: cuackticias,
    );
  }
}