import 'package:serverpod/serverpod.dart' hide Order;

import '../generated/protocol.dart';

/// Consultas de las listas de productos curadas desde el panel de
/// administración.
///
/// Una lista "curada" son filas en [CuratedShelfItem] cuyo [position] define
/// el orden. Si no hay curationado para [slug] la consulta devuelve una lista
/// vacía y la home aplica su lista por defecto (ver `HomeEndpoint`).
class CuratedShelfQuery {
  const CuratedShelfQuery._();

  /// Productos publicados de la lista [slug] en el orden elegido por el
  /// admin. Devuelve lista vacía si el slug no existe o no está curado.
  ///
  /// Filtra por `published == true` para que un pato despublicado después de
  /// ser curado desaparezca de la home sin tocar el trabajo del panel.
  static Future<List<Product>> products(
    Session session,
    String slug, {
    Transaction? transaction,
  }) async {
    final shelfId = await _shelfId(session, slug, transaction: transaction);
    if (shelfId == null) return const [];
    final items = await CuratedShelfItem.db.find(
      session,
      where: (t) => t.shelfId.equals(shelfId),
      orderBy: (t) => t.position,
      include: CuratedShelfItem.include(product: Product.include()),
      transaction: transaction,
    );
    return [
      for (final item in items)
        if (item.product != null && item.product!.published) item.product!,
    ];
  }

  /// Ids de producto de la lista [slug] en orden, incluidos los patos
  /// despublicados. Es lo que necesita el panel de administración para no
  /// perder el trabajo hecho si alguien despublica un pato.
  static Future<List<int>> productIds(
    Session session,
    String slug, {
    Transaction? transaction,
  }) async {
    final shelfId = await _shelfId(session, slug, transaction: transaction);
    if (shelfId == null) return const [];
    final items = await CuratedShelfItem.db.find(
      session,
      where: (t) => t.shelfId.equals(shelfId),
      orderBy: (t) => t.position,
      transaction: transaction,
    );
    return [for (final item in items) item.productId];
  }

  static Future<int?> _shelfId(
    Session session,
    String slug, {
    Transaction? transaction,
  }) async {
    final shelf = await CuratedShelf.db.findFirstRow(
      session,
      where: (t) => t.slug.equals(slug),
      transaction: transaction,
    );
    return shelf?.id;
  }
}
