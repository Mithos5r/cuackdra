import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../l10n/app_localizations.dart';

/// Sellos de confianza (SSL, eco-box, garantía).
class TrustBadges extends StatelessWidget {
  const TrustBadges({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final items = [
      (Icons.verified_user_outlined, l10n.trustSsl),
      (Icons.inventory_2_outlined, l10n.trustEcoBox),
      (Icons.undo, l10n.trustWarranty),
    ];

    return Row(
      children: [
        for (final (icon, label) in items)
          Expanded(
            child: Column(
              children: [
                Icon(icon, size: 22, color: AppColors.textMuted),
                const SizedBox(height: 4),
                Text(
                  label,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: AppColors.textMuted,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
