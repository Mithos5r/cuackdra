import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../l10n/app_localizations.dart';

/// Sección 2 del checkout: Datos de Facturación.
///
/// Checkbox "Usar la misma dirección que el envío" (activo por defecto).
/// Si se desactiva, muestra campos de facturación. Se expone [validate].
class BillingAddressForm extends StatefulWidget {
  final String? receiverName;

  const BillingAddressForm({super.key, this.receiverName});

  @override
  State<BillingAddressForm> createState() => BillingAddressFormState();
}

class BillingAddressFormState extends State<BillingAddressForm> {
  bool _sameAsShipping = true;
  final _nameCtrl = TextEditingController();
  final _taxIdCtrl = TextEditingController();
  final _postalCtrl = TextEditingController();
  final _addressCtrl = TextEditingController();

  bool get sameAsShipping => _sameAsShipping;

  /// Rellena la facturación con los datos del último pedido. Si el pedido
  /// anterior usaba una dirección distinta al envío, activa los campos.
  void prefill({
    required String name,
    required String taxId,
    required String postalCode,
    required String address,
    required bool separate,
  }) {
    _nameCtrl.text = name;
    _taxIdCtrl.text = taxId;
    _postalCtrl.text = postalCode;
    _addressCtrl.text = address;
    if (_sameAsShipping != separate) {
      setState(() => _sameAsShipping = !separate);
    }
  }

  /// Datos de facturación separados (vacios si se usa la misma dirección).
  ({String? name, String? taxId, String? postal, String? address})
  get billingData => _sameAsShipping
      ? (name: null, taxId: null, postal: null, address: null)
      : (
          name: _nameCtrl.text.trim(),
          taxId: _taxIdCtrl.text.trim(),
          postal: _postalCtrl.text.trim(),
          address: _addressCtrl.text.trim(),
        );

  /// Devuelve `true` si no hay campos de facturación, o si los campos son
  /// válidos cuando se usa dirección de facturación separada.
  bool validate() {
    if (_sameAsShipping) return true;
    final valid =
        _nameCtrl.text.trim().isNotEmpty && _taxIdCtrl.text.trim().isNotEmpty;
    if (!valid) setState(() {});
    return valid;
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _taxIdCtrl.dispose();
    _postalCtrl.dispose();
    _addressCtrl.dispose();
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
          _toggleRow(context, l10n),
          if (!_sameAsShipping) ...[
            const SizedBox(height: 12),
            _separatorDash,
            const SizedBox(height: 12),
            _field(
              context,
              _nameCtrl,
              l10n.coBillingNameLabel,
              l10n.coBillingNameHint,
              Icons.badge_outlined,
              autofillHints: const [AutofillHints.name],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _field(
                    context,
                    _taxIdCtrl,
                    l10n.coBillingTaxIdLabel,
                    l10n.coBillingTaxIdHint,
                    Icons.verified_user_outlined,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _field(
                    context,
                    _postalCtrl,
                    l10n.coBillingPostalLabel,
                    l10n.coBillingPostalHint,
                    Icons.markunread_mailbox_outlined,
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    autofillHints: const [AutofillHints.postalCode],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            _field(
              context,
              _addressCtrl,
              l10n.coBillingAddressLabel,
              l10n.coBillingAddressHint,
              Icons.location_city_outlined,
              autofillHints: const [AutofillHints.streetAddressLine1],
            ),
          ],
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
              color: AppColors.tertiaryContainer.withValues(alpha: 0.4),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.receipt_long_outlined,
              size: 16,
              color: AppColors.tertiary,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.coBillingTitle,
                  style: Theme.of(context).textTheme.titleSmall
                      ?.copyWith(fontWeight: FontWeight.w800),
                ),
                Text(
                  l10n.coBillingSubtitle,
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

  Widget _toggleRow(BuildContext context, AppLocalizations l10n) {
    return GestureDetector(
      onTap: () => setState(() => _sameAsShipping = !_sameAsShipping),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Checkbox(
              value: _sameAsShipping,
              onChanged: (v) => setState(() => _sameAsShipping = v ?? true),
              activeColor: AppColors.primary,
              visualDensity: VisualDensity.compact,
            ),
            const SizedBox(width: 4),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.coSameAddressToggle,
                    style: Theme.of(context).textTheme.labelSmall
                        ?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  Text(
                    l10n.coSameAddressHint(widget.receiverName ?? ''),
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.onSurfaceVariant,
                      fontSize: 11,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _field(
    BuildContext context,
    TextEditingController ctrl,
    String label,
    String hint,
    IconData icon, {
    TextInputType? keyboardType,
    List<TextInputFormatter>? inputFormatters,
    Iterable<String>? autofillHints,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
            color: AppColors.onSurface,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 6),
        TextField(
          controller: ctrl,
          keyboardType: keyboardType,
          inputFormatters: inputFormatters,
          autofillHints: autofillHints,
          textInputAction: TextInputAction.next,
          style: Theme.of(context).textTheme.bodyMedium
              ?.copyWith(color: AppColors.onSurface),
          decoration: InputDecoration(
            isDense: true,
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
          ),
        ),
      ],
    );
  }

  static final _separatorDash = DottedSeparator();
}

class DottedSeparator extends StatelessWidget {
  const DottedSeparator({super.key});
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final w = constraints.maxWidth;
        return CustomPaint(size: Size(w, 1), painter: _DottedPainter());
      },
    );
  }
}

class _DottedPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.outlineVariant.withValues(alpha: 0.3);
    const dashW = 4.0;
    const gap = 4.0;
    double x = 0;
    while (x < size.width) {
      canvas.drawLine(Offset(x, 0), Offset(x + dashW, 0), paint);
      x += dashW + gap;
    }
  }

  @override
  bool shouldRepaint(_DottedPainter old) => false;
}
