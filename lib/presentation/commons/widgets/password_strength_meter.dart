import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_tokens.dart';
import '../../../core/theme/app_colors.dart';

/// Requisito individual del medidor de fortaleza: [label] se mostrará junto a
/// un icono en la checklist y [isMet] decide si se cumple con [password].
class PasswordRequirement {
  final String label;
  final bool Function(String password) isMet;

  const PasswordRequirement({required this.label, required this.isMet});
}

/// Medidor de fortaleza "Fortaleza del Nido" (V3): barra segmentada de 3
/// tramos + checklist de requisitos en vivo. Se usa en el registro y en el
/// cambio de contraseña.
class PasswordStrengthMeter extends StatelessWidget {
  final String password;
  final String title;
  final String emptyLabel;
  final String weakLabel;
  final String mediumLabel;
  final String strongLabel;
  final List<PasswordRequirement> requirements;

  const PasswordStrengthMeter({
    super.key,
    required this.password,
    required this.title,
    required this.emptyLabel,
    required this.weakLabel,
    required this.mediumLabel,
    required this.strongLabel,
    required this.requirements,
  });

  int get _score => requirements.where((r) => r.isMet(password)).length;

  @override
  Widget build(BuildContext context) {
    final isEmpty = password.isEmpty;

    String strengthLabel;
    Color labelColor;
    final barColors = List.generate(
      3,
      (_) => AppColors.surfaceContainerHighest,
    );

    if (isEmpty) {
      strengthLabel = emptyLabel;
      labelColor = AppColors.onSurfaceVariant;
    } else if (_score <= 2) {
      strengthLabel = weakLabel;
      labelColor = AppColors.error;
      barColors[0] = AppColors.error;
    } else if (_score == 3) {
      strengthLabel = mediumLabel;
      labelColor = AppColors.primary;
      barColors[0] = AppColors.primaryFixedDim;
      barColors[1] = AppColors.primaryFixedDim;
    } else {
      strengthLabel = strongLabel;
      labelColor = AppColors.mintText;
      barColors[0] = AppColors.mint;
      barColors[1] = AppColors.mint;
      barColors[2] = AppColors.mint;
    }

    final labelStyle = Theme.of(context).textTheme.labelMedium
        ?.copyWith(color: labelColor, fontWeight: FontWeight.w800);

    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title.toUpperCase(),
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: AppColors.onSurfaceVariant,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.6,
                ),
              ),
              Text(strengthLabel, style: labelStyle),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              for (var i = 0; i < barColors.length; i++) ...[
                if (i > 0) const SizedBox(width: 4),
                Expanded(
                  child: Container(
                    height: 6,
                    decoration: BoxDecoration(
                      color: barColors[i],
                      borderRadius: BorderRadius.circular(AppRadius.pill),
                    ),
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 12),
          for (final requirement in requirements)
            _RequirementRow(
              met: requirement.isMet(password),
              label: requirement.label,
            ),
        ],
      ),
    );
  }
}

class _RequirementRow extends StatelessWidget {
  final bool met;
  final String label;

  const _RequirementRow({required this.met, required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          Icon(
            met ? Icons.check_circle : Icons.radio_button_unchecked,
            size: 16,
            color: met ? AppColors.mintText : AppColors.outlineVariant,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              label,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: met ? AppColors.mintText : AppColors.onSurfaceVariant,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
