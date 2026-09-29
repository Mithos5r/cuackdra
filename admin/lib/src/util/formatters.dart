import 'package:cuackdra_client/cuackdra_client.dart' as cuackdra;
import 'package:intl/intl.dart';

final _formatter = NumberFormat.currency(locale: 'es_ES', symbol: '€');

/// Formatea centimos a euros con símbolo de moneda.
String formatCents(int cents) => _formatter.format(cents / 100);

/// Formatea centimos para un campo de texto editable: solo el número, con coma
/// decimal, sin símbolo ni separador de miles.
///
/// No se puede partir de [formatCents] porque el patrón de `es` de CLR es
/// `#,##0.00 ¤`, con un espacio duro (U+00A0) antes del símbolo, que no es el
/// espacio normal y no se puede quitar con `replaceAll(' €', '')`.
String formatCentsForInput(int cents) =>
    (cents / 100).toStringAsFixed(2).replaceAll('.', ',');

/// Convierte lo que el usuario escribe en un campo de precio a centimos.
///
/// Tolera lo que una persona teclea de verdad: coma o punto decimal, espacios
/// duros o normales y el símbolo de euro pegado. Devuelve `null` si no hay un
/// número válido.
int? parseEuroToCents(String raw) {
  final cleaned = raw
      .replaceAll(' ', '')
      .replaceAll(' ', '')
      .replaceAll('€', '')
      .trim();
  if (cleaned.isEmpty) return null;

  final normalized = cleaned.contains(',')
      ? cleaned.replaceAll('.', '').replaceAll(',', '.')
      : cleaned;
  final value = double.tryParse(normalized);
  if (value == null || value.isNaN || value.isInfinite) return null;
  return (value * 100).round();
}

/// Etiqueta humana de un estado de pedido.
String orderStatusLabel(cuackdra.OrderStatus status) {
  return switch (status) {
    cuackdra.OrderStatus.preparing => 'Preparando',
    cuackdra.OrderStatus.in_transit => 'En camino',
    cuackdra.OrderStatus.delivered => 'Entregado',
    cuackdra.OrderStatus.cancelled => 'Cancelado',
  };
}

/// Etiqueta humana a partir del nombre del enum (para serialización).
String orderStatusLabelFromName(String name) {
  return switch (name) {
    'preparing' => 'Preparando',
    'in_transit' => 'En camino',
    'delivered' => 'Entregado',
    'cancelled' => 'Cancelado',
    _ => name,
  };
}

/// Formatea una fecha a es-ES corto con hora.
String formatDateTime(DateTime dt) =>
    DateFormat('dd/MM/yyyy HH:mm', 'es_ES').format(dt);
