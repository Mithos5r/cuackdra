import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_tokens.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../l10n/app_localizations.dart';

/// Barra de checkout del carrito (total + botón continuar).
class CheckoutBar extends StatelessWidget {
  final String total;
  final bool isAuthenticated;
  final VoidCallback onCheckout;

  const CheckoutBar({
    super.key,
    required this.total,
    required this.isAuthenticated,
    required this.onCheckout,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        border: Border(top: BorderSide(color: AppColors.warmBorder)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
          child: Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    l10n.totalToPay,
                    style: Theme.of(context).textTheme.labelSmall
                        ?.copyWith(color: AppColors.textMuted),
                  ),
                  Text(
                    total,
                    style: Theme.of(context).textTheme.titleMedium
                        ?.copyWith(fontWeight: FontWeight.w800),
                  ),
                ],
              ),
              const SizedBox(width: 16),
              Expanded(
                child: FilledButton.icon(
                  onPressed: onCheckout,
                  style: FilledButton.styleFrom(
                    backgroundColor: isAuthenticated
                        ? AppColors.primaryContainer
                        : AppColors.secondaryContainer,
                    foregroundColor: isAuthenticated
                        ? AppColors.textPrimary
                        : AppColors.onSecondaryContainer,
                    padding: const EdgeInsets.symmetric(vertical: AppSpacing.lg),
                  ),
                  icon: Icon(
                    isAuthenticated
                        ? Icons.arrow_forward
                        : Icons.person_add_alt_1,
                  ),
                  label: Text(
                    isAuthenticated ? l10n.processOrder : l10n.createAccount,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
