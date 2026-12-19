import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';

/// Interpreta el color de fondo de un producto (`tintColorHex` en formato
/// `0xAARRGGBB`, `#RRGGBB`, `AARRGGBB` o `RRGGBB`) con un valor por defecto
/// consistente.
class ProductTint {
  const ProductTint._();

  static const Color fallback = AppColors.surfaceContainer;

  static Color parse(String? hex) {
    if (hex == null) return fallback;
    var value = hex.trim().toLowerCase();
    if (value.startsWith('#')) value = value.substring(1);
    if (value.startsWith('0x')) value = value.substring(2);
    if (value.length == 6) value = 'ff$value';
    if (value.length != 8) return fallback;
    final parsed = int.tryParse(value, radix: 16);
    return parsed == null ? fallback : Color(parsed);
  }
}
