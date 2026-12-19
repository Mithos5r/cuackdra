import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_tokens.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../l10n/app_localizations.dart';
import 'transfer_info_card.dart';

/// Método de pago seleccionado en el checkout.
///
/// De momento solo la transferencia IBAN está operativa: no se recogen datos
/// de tarjeta que no se van a cobrar (ver CODE-B-03).
enum PaymentMethod { transfer }

/// Sección 3 del checkout: Método de Pago (transferencia IBAN).
class PaymentMethodSelector extends StatefulWidget {
  final String? receiverName;

  /// Se notifica al cambiar de método de pago (para actualizar el CTA).
  final ValueChanged<PaymentMethod>? onMethodChanged;

  const PaymentMethodSelector({
    super.key,
    this.receiverName,
    this.onMethodChanged,
  });

  @override
  State<PaymentMethodSelector> createState() => PaymentMethodSelectorState();
}

class PaymentMethodSelectorState extends State<PaymentMethodSelector> {
  static const PaymentMethod _method = PaymentMethod.transfer;

  PaymentMethod get selectedMethod => _method;

  /// La transferencia no requiere datos adicionales en el formulario.
  bool validate(AppLocalizations l10n) => true;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        border: Border.all(
          color: AppColors.outlineVariant.withValues(alpha: 0.3),
        ),
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionHeader(context, l10n),
          const SizedBox(height: 12),
          _transferView(context, l10n),
        ],
      ),
    );
  }

  Widget _sectionHeader(BuildContext context, AppLocalizations l10n) {
    return Container(
      padding: const EdgeInsets.only(bottom: 8),
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: AppColors.outlineVariant, width: 0.3),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: AppColors.primaryContainer,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.payments_outlined,
              size: 16,
              color: AppColors.onPrimaryContainer,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.coPaymentTitle,
                  style: Theme.of(context).textTheme.titleSmall
                      ?.copyWith(fontWeight: FontWeight.w800),
                ),
                Text(
                  l10n.coPaymentSubtitleTransfer,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.onSurfaceVariant,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _transferView(BuildContext context, AppLocalizations l10n) {
    final theme = Theme.of(context);
    return Column(
      key: const ValueKey('transfer'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLow,
            borderRadius: BorderRadius.circular(AppRadius.sm),
            border: Border.all(
              color: AppColors.secondary.withValues(alpha: 0.2),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.info_outline,
                    size: 20,
                    color: AppColors.secondary,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      l10n.coTransferTitle,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: AppColors.secondary,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                l10n.coTransferBody,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: AppColors.onSurfaceVariant,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 12),
              TransferInfoCard(
                label: l10n.coIbanLabel,
                text: l10n.coIbanCode,
                caption: l10n.coIbanBank,
                copyValue: l10n.coIbanCode,
                copyTooltip: l10n.coIbanCopy,
                copySnack: l10n.coIbanCopied,
              ),
              const SizedBox(height: 10),
              TransferInfoCard(
                label: l10n.coConceptLabel,
                text: l10n.coConceptPending,
                textStyle: theme.textTheme.bodySmall?.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w800,
                ),
                badge: l10n.coConceptBadge,
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
          child: Row(
            children: [
              Icon(
                Icons.attach_email_outlined,
                size: 16,
                color: AppColors.primary,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  l10n.coTransferEmailNote,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: AppColors.onSurfaceVariant,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
