import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_tokens.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/motion.dart';

/// Píldora de filtro seleccionable (favoritos, pedidos). Si [enabled] es falso
/// y no está [selected], se muestra atenuada para indicar "sin resultados".
class SelectablePill extends StatelessWidget {
  final String label;
  final bool selected;
  final bool enabled;
  final VoidCallback onTap;

  const SelectablePill({
    super.key,
    required this.label,
    required this.selected,
    this.enabled = true,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final muted = !enabled && !selected;

    return Semantics(
      button: true,
      selected: selected,
      enabled: enabled || selected,
      label: label,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: appMotionDuration(context, const Duration(milliseconds: 200)),
          constraints: const BoxConstraints(minHeight: 44),
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: 10),
          decoration: BoxDecoration(
            color: selected
                ? AppColors.textPrimary
                : AppColors.surfaceContainerLowest,
            borderRadius: BorderRadius.circular(AppRadius.pill),
            border: Border.all(
              color: selected ? AppColors.textPrimary : AppColors.warmBorder,
            ),
          ),
          child: Center(
            child: Text(
              label,
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: selected
                    ? Colors.white
                    : muted
                    ? AppColors.textMuted
                    : AppColors.textPrimary,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
