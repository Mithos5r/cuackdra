import 'package:intl/intl.dart';

const List<String> _months = [
  'Ene',
  'Feb',
  'Mar',
  'Abr',
  'May',
  'Jun',
  'Jul',
  'Ago',
  'Sep',
  'Oct',
  'Nov',
  'Dic',
];

final NumberFormat _euro = NumberFormat.currency(
  locale: 'es_ES',
  symbol: '€',
  decimalDigits: 2,
);

String formatCents(int cents) => _euro.format(cents / 100);

String formatPrice(double value) => _euro.format(value);

String formatDate(DateTime date) {
  final local = date.toLocal();
  return '${local.day} ${_months[local.month - 1]} ${local.year}';
}

String formatTime(DateTime date) {
  final local = date.toLocal();
  final hour = local.hour.toString().padLeft(2, '0');
  final minute = local.minute.toString().padLeft(2, '0');
  return '$hour:$minute';
}

String formatDateTimeShort(DateTime date) {
  final local = date.toLocal();
  return '${formatDate(local)} • ${formatTime(local)}';
}

/// Devuelve "Hoy", "Mañana" o la fecha corta según la cercanía con la fecha
/// actual.
String relativeDay(DateTime date) {
  final local = date.toLocal();
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final day = DateTime(local.year, local.month, local.day);
  final diff = day.difference(today).inDays;
  if (diff == 0) return 'Hoy';
  if (diff == 1) return 'Mañana';
  return formatDate(local);
}
