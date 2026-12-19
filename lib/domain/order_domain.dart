import 'product.dart';

/// Resumen de un pedido para la lista "Mis Pedidos".
class OrderListItemDomain {
  final int id;
  final String label;
  final String status;
  final int totalCents;
  final DateTime createdAt;
  final DateTime? eta;
  final int itemCount;
  final int cuacksEarned;

  /// Datos de entrega mínimos para mostrar en listados/detalle.
  final String? receiverName;
  final String? shippingCity;
  final String? paymentMethod;

  const OrderListItemDomain({
    required this.id,
    required this.label,
    required this.status,
    required this.totalCents,
    required this.createdAt,
    this.eta,
    required this.itemCount,
    required this.cuacksEarned,
    this.receiverName,
    this.shippingCity,
    this.paymentMethod,
  });

  double get total => totalCents / 100;
}

/// Línea de pedido (producto + cantidad + importe) para el detalle.
class OrderItemDomain {
  final int productId;
  final Product? product;
  final int quantity;
  final int unitPriceCents;
  final int cuackPointsEarned;

  const OrderItemDomain({
    required this.productId,
    this.product,
    required this.quantity,
    required this.unitPriceCents,
    required this.cuackPointsEarned,
  });

  double get unitPrice => unitPriceCents / 100;

  double get lineTotal => unitPrice * quantity;
}

/// Dirección de entrega, facturación y método de pago recogidos en el
/// checkout y persistidos en el pedido.
class ShippingInfoDomain {
  final String receiverName;
  final String address;
  final String postalCode;
  final String city;
  final String phone;

  /// 'card' (tarjeta/pasarela) o 'transfer' (transferencia IBAN).
  final String paymentMethod;
  final bool billingSameAsShipping;
  final String? billingName;
  final String? billingTaxId;
  final String? billingPostalCode;
  final String? billingAddress;

  const ShippingInfoDomain({
    required this.receiverName,
    required this.address,
    required this.postalCode,
    required this.city,
    required this.phone,
    required this.paymentMethod,
    required this.billingSameAsShipping,
    this.billingName,
    this.billingTaxId,
    this.billingPostalCode,
    this.billingAddress,
  });

  /// Texto de concepto de la transferencia (ej. "PEDIDO-CQ-9923 (Lucas)").
  String transferConcept(String orderLabel) =>
      'PEDIDO-$orderLabel ($receiverName)';
}

/// Detalle completo de un pedido: cabecera + líneas + cuacks acumulados.
class OrderDetailDomain {
  final OrderListItemDomain order;
  final List<OrderItemDomain> items;
  final int cuacksEarned;

  /// Datos del checkout; `null` en pedidos históricos sin dirección.
  final ShippingInfoDomain? shippingInfo;

  const OrderDetailDomain({
    required this.order,
    required this.items,
    required this.cuacksEarned,
    this.shippingInfo,
  });
}
