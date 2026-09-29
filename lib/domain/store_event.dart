/// Tipos de cambio difundidos en tiempo real por el servidor (Message Central).
enum StoreEventKind {
  catalogChanged,
  favoriteChanged,
  orderCreated,
  orderStatusChanged,

  /// La curaduría de la home cambió desde el panel (listas de patos, orden o
  /// visibilidad de cuackticias).
  homeContentChanged,
}

/// Qué partes de la UI quedan obsoletas ante un [StoreEvent].
enum StoreUpdateTarget {
  home,
  pdp,
  favorites,
  orders,
  orderDetail,
  profile,
}

/// Cambio del almacén publicado por el servidor. Es el evento de dominio
/// neutral (no depende del protocolo generado por Serverpod); el repositorio
/// remoto traduce `StoreUpdate` (client) a este modelo.
class StoreEvent {
  const StoreEvent({
    required this.kind,
    this.productId,
    this.orderId,
    this.favoriteProductId,
    this.favoriteAdded,
  });

  final StoreEventKind kind;

  /// Id del producto implicado (catálogo/favoritos), como String de dominio.
  final String? productId;

  /// Id del pedido implicado.
  final int? orderId;

  final String? favoriteProductId;

  /// `true` si el favorito acaba de añadirse, `false` si se elimina.
  final bool? favoriteAdded;
}

/// Mapeo puro evento → objetivos de invalidación. Vive en dominio para poder
/// testearlo sin Riverpod ni el client generado.
Set<StoreUpdateTarget> storeUpdateTargets(StoreEvent event) {
  switch (event.kind) {
    case StoreEventKind.catalogChanged:
      return {
        StoreUpdateTarget.home,
        if (event.productId != null) StoreUpdateTarget.pdp,
      };
    case StoreEventKind.favoriteChanged:
      return {StoreUpdateTarget.favorites, StoreUpdateTarget.profile};
    case StoreEventKind.homeContentChanged:
      // "Amor Patónico" vive en la pantalla de favoritos, así que la sección
      // curada también se invalida ahí.
      return {StoreUpdateTarget.home, StoreUpdateTarget.favorites};
    case StoreEventKind.orderCreated:
    case StoreEventKind.orderStatusChanged:
      return {
        StoreUpdateTarget.orders,
        if (event.orderId != null) StoreUpdateTarget.orderDetail,
        StoreUpdateTarget.profile,
      };
  }
}