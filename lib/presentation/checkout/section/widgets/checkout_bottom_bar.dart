import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../l10n/app_localizations.dart';

/// Barra fija inferior del checkout: total con envío + CTA principal.
class CheckoutBottomBar extends StatelessWidget {
  final String total;
  final bool isTransfer;
  final bool loading;
  final VoidCallback onPay;

  const CheckoutBottomBar({
    super.key,
    required this.total,
    required this.isTransfer,
    required this.loading,
    required this.onPay,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest.withValues(alpha: 0.95),
        border: Border(
          top: BorderSide(
            color: AppColors.outlineVariant.withValues(alpha: 0.3),
          ),
        ),
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadowBar,
            blurRadius: 24,
            offset: Offset(0, -8),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
          child: Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    l10n.coTotalWithShipping,
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: AppColors.outline,
                      fontSize: 12,
                      letterSpacing: 0.6,
                    ),
                  ),
                  Text(
                    total,
                    style: Theme.of(context).textTheme.titleLarge
                        ?.copyWith(fontWeight: FontWeight.w900),
                  ),
                ],
              ),
              const SizedBox(width: 16),
              Expanded(
                child: SizedBox(
                  height: 52,
                  child: FilledButton.icon(
                    onPressed: loading ? null : onPay,
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.primaryContainer,
                      foregroundColor: AppColors.onPrimaryContainer,
                      disabledBackgroundColor: AppColors.primaryContainer
                          .withValues(alpha: 0.6),
                      disabledForegroundColor: AppColors.onPrimaryContainer
                          .withValues(alpha: 0.7),
                      shape: const StadiumBorder(),
                      elevation: 0,
                    ),
                    icon: loading
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              strokeWidth: 2.2,
                              color: AppColors.onPrimaryContainer,
                            ),
                          )
                        : Icon(
                            isTransfer
                                ? Icons.account_balance
                                : Icons.lock_outline,
                            size: 20,
                          ),
                    label: Text(
                      isTransfer
                          ? l10n.coConfirmTransfer
                          : l10n.coPayNowCard(total),
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 13,
                      ),
                    ),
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
