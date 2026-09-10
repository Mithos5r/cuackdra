import 'package:flutter/material.dart';

/// Interpreta el color de fondo de un producto (`tintColorHex` en formato
/// `0xAARRGGBB`) con un valor por defecto consistente.
class ProductTint {
  const ProductTint._();

  static const Color fallback = Color(0xFFE7EEFF);

  static Color parse(String? hex) {
    if (hex == null) return fallback;
    final value = int.tryParse(hex.replaceFirst('0xFF', 'FF'), radix: 16);
    return value == null ? fallback : Color(value);
  }
}
