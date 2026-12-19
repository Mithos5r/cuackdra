import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_tokens.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../l10n/app_localizations.dart';

/// Barra de acciones inferior del PDP (Añadir / Comprar).
class StickyCtaBar extends StatelessWidget {
  final String total;
  final VoidCallback? onAdd;
  final VoidCallback? onBuy;

  const StickyCtaBar({
    super.key,
    required this.total,
    required this.onAdd,
    required this.onBuy,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        boxShadow: AppTheme.elevatedShadow,
        border: Border(top: BorderSide(color: AppColors.warmBorder)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
          child: Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: onAdd,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.textPrimary,
                    side: const BorderSide(color: AppColors.warmBorder),
                    padding: const EdgeInsets.symmetric(vertical: AppSpacing.lg),
                  ),
                  child: Text(l10n.add),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                flex: 2,
                child: FilledButton(
                  onPressed: onBuy,
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.primaryContainer,
                    foregroundColor: AppColors.textPrimary,
                    padding: const EdgeInsets.symmetric(vertical: AppSpacing.lg),
                  ),
                  child: Text(l10n.buyNowWithPrice(total)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
