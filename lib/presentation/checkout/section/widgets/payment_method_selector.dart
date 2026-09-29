import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../l10n/app_localizations.dart';
import 'transfer_info_card.dart';

/// Método de pago seleccionado en el checkout.
enum PaymentMethod { card, transfer }

/// Sección 3 del checkout: Método de Pago.
///
/// Selector de tabs Tarjeta/Pasarela ↔ Transferencia IBAN con formularios
/// condicionales. Expone [selectedMethod] y [validate].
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
  PaymentMethod _method = PaymentMethod.card;

  final _cardNumberCtrl = TextEditingController();
  final _expiryCtrl = TextEditingController();
  final _cvvCtrl = TextEditingController();
  final _holderCtrl = TextEditingController();

  String? _cardNumberError;
  String? _expiryError;
  String? _cvvError;
  String? _holderError;

  PaymentMethod get selectedMethod => _method;

  /// Valida el formulario correspondiente al método activo.
  bool validate(AppLocalizations l10n) {
    if (_method == PaymentMethod.transfer) return true;
    var valid = true;
    setState(() {
      final cardNumber = _cardNumberCtrl.text.trim().replaceAll(' ', '');
      if (cardNumber.length < 15 || !RegExp(r'^\d+$').hasMatch(cardNumber)) {
        _cardNumberError = l10n.coCardNumberInvalid;
        valid = false;
      } else {
        _cardNumberError = null;
      }
      final expiry = _expiryCtrl.text.trim();
      if (!RegExp(r'^\d{2}/\d{2}$').hasMatch(expiry)) {
        _expiryError = l10n.coExpiryInvalid;
        valid = false;
      } else {
        _expiryError = null;
      }
      final cvv = _cvvCtrl.text.trim();
      if (cvv.length < 3 || !RegExp(r'^\d+$').hasMatch(cvv)) {
        _cvvError = l10n.coCvvInvalid;
        valid = false;
      } else {
        _cvvError = null;
      }
      if (_holderCtrl.text.trim().isEmpty) {
        _holderError = l10n.coCardHolderRequired;
        valid = false;
      } else {
        _holderError = null;
      }
    });
    return valid;
  }

  @override
  void dispose() {
    _cardNumberCtrl.dispose();
    _expiryCtrl.dispose();
    _cvvCtrl.dispose();
    _holderCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        border: Border.all(
          color: AppColors.outlineVariant.withValues(alpha: 0.3),
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionHeader(context, l10n),
          const SizedBox(height: 12),
          _methodTabs(context, l10n),
          const SizedBox(height: 12),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 200),
            child: _method == PaymentMethod.card
                ? _cardView(context, l10n)
                : _transferView(context, l10n),
          ),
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
                  l10n.coPaymentSubtitle,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.onSurfaceVariant,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _methodTabs(BuildContext context, AppLocalizations l10n) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: _tab(
              context,
              l10n.coPayCard,
              Icons.credit_card,
              PaymentMethod.card,
            ),
          ),
          const SizedBox(width: 6),
          Expanded(
            child: _tab(
              context,
              l10n.coPayTransfer,
              Icons.account_balance,
              PaymentMethod.transfer,
            ),
          ),
        ],
      ),
    );
  }

  Widget _tab(
    BuildContext context,
    String label,
    IconData icon,
    PaymentMethod method,
  ) {
    final active = _method == method;
    return GestureDetector(
      onTap: () {
        setState(() => _method = method);
        widget.onMethodChanged?.call(method);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        height: 48,
        decoration: BoxDecoration(
          color: active ? AppColors.surfaceContainerLowest : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: active
                ? AppColors.primary.withValues(alpha: 0.2)
                : Colors.transparent,
          ),
          boxShadow: active
              ? const [
                  BoxShadow(
                    color: Color(0x0A1E293B),
                    blurRadius: 4,
                    offset: Offset(0, 2),
                  ),
                ]
              : const [],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 18,
              color: active ? AppColors.primary : AppColors.onSurfaceVariant,
            ),
            const SizedBox(width: 6),
            Flexible(
              child: Text(
                label,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                  fontSize: 11,
                  color: active
                      ? AppColors.onSurface
                      : AppColors.onSurfaceVariant,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _cardView(BuildContext context, AppLocalizations l10n) {
    final theme = Theme.of(context);
    return Column(
      key: const ValueKey('card'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Row(
                children: [
                  Icon(Icons.security, size: 14, color: AppColors.secondary),
                  const SizedBox(width: 6),
                  Flexible(
                    child: Text(
                      l10n.coCardSecure,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: AppColors.onSurfaceVariant,
                        fontSize: 11,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: AppColors.surfaceContainer,
                borderRadius: BorderRadius.circular(4),
              ),
              child: const Text(
                'VISA',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 0.4,
                ),
              ),
            ),
            const SizedBox(width: 4),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: AppColors.surfaceContainer,
                borderRadius: BorderRadius.circular(4),
              ),
              child: const Text(
                'MC',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 0.4,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        _cardNumberField(context, l10n),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _field(
                context,
                _expiryCtrl,
                l10n.coExpiryLabel,
                l10n.coExpiryHint,
                Icons.calendar_today_outlined,
                _expiryError,
                autofillHints: const [AutofillHints.creditCardExpirationDate],
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _field(
                context,
                _cvvCtrl,
                l10n.coCvvLabel,
                l10n.coCvvHint,
                Icons.lock_outline,
                _cvvError,
                obscure: true,
                maxLength: 4,
                autofillHints: const [AutofillHints.creditCardSecurityCode],
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        _field(
          context,
          _holderCtrl,
          l10n.coCardHolderLabel,
          l10n.coCardHolderHint,
          Icons.person_outline,
          _holderError,
          autofillHints: const [AutofillHints.creditCardName],
        ),
      ],
    );
  }

  Widget _cardNumberField(BuildContext context, AppLocalizations l10n) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.coCardNumberLabel,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
            color: AppColors.onSurface,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 6),
        Row(
          children: [
            Expanded(
              child: _field(
                context,
                _cardNumberCtrl,
                '',
                l10n.coCardNumberHint,
                Icons.credit_card,
                _cardNumberError,
                keyboardType: TextInputType.number,
                autofillHints: const [AutofillHints.creditCardNumber],
              ),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: AppColors.primaryContainer.withValues(alpha: 0.4),
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                l10n.coCardProtectionBadge,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _field(
    BuildContext context,
    TextEditingController ctrl,
    String label,
    String hint,
    IconData icon,
    String? error, {
    TextInputType? keyboardType,
    bool obscure = false,
    int? maxLength,
    Iterable<String>? autofillHints,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label.isNotEmpty) ...[
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: AppColors.onSurface,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 6),
        ],
        TextField(
          controller: ctrl,
          keyboardType: keyboardType,
          obscureText: obscure,
          maxLength: maxLength,
          autofillHints: autofillHints,
          textInputAction: TextInputAction.next,
          style: Theme.of(context).textTheme.bodyMedium
              ?.copyWith(color: AppColors.onSurface),
          decoration: InputDecoration(
            isDense: true,
            counterText: '',
            hintText: hint,
            hintStyle: TextStyle(
              color: AppColors.outline.withValues(alpha: 0.6),
            ),
            prefixIcon: Icon(icon, size: 20, color: AppColors.outline),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 14,
            ),
            filled: true,
            fillColor: AppColors.surfaceContainerLowest,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: AppColors.outlineVariant),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: AppColors.outlineVariant),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(
                color: AppColors.primary,
                width: 1.4,
              ),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppColors.error, width: 1.4),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppColors.error, width: 1.6),
            ),
            errorText: error,
            errorStyle: Theme.of(context).textTheme.bodySmall
                ?.copyWith(color: AppColors.error, fontWeight: FontWeight.w600),
          ),
        ),
      ],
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
            borderRadius: BorderRadius.circular(12),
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
                  Text(
                    l10n.coTransferTitle,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: AppColors.secondary,
                      fontWeight: FontWeight.w800,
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
          padding: const EdgeInsets.symmetric(horizontal: 4),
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
                    fontSize: 11,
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
