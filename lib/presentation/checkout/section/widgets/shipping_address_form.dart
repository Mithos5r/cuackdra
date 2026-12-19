import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import '../../../../core/theme/app_tokens.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../l10n/app_localizations.dart';

/// Resultado validado del formulario de dirección de envío.
class ShippingFormData {
  final String receiverName;
  final String address;
  final String postalCode;
  final String city;
  final String phone;

  const ShippingFormData({
    required this.receiverName,
    required this.address,
    required this.postalCode,
    required this.city,
    required this.phone,
  });
}

/// Sección 1 del checkout: Dirección de Entrega.
///
/// Exponen [validate] que devuelve `ShippingFormData?` (`null` si hay errores).
class ShippingAddressForm extends StatefulWidget {
  /// Se notifica con cada cambio del nombre del receptor (para el concepto de
  /// la transferencia y la facturación).
  final ValueChanged<String>? onReceiverNameChanged;

  const ShippingAddressForm({super.key, this.onReceiverNameChanged});

  @override
  ShippingAddressFormState createState() => ShippingAddressFormState();

  /// Helper para obtener el estado desde un callback.
  static ShippingAddressFormState? of(BuildContext context) {
    return context.findAncestorStateOfType<ShippingAddressFormState>();
  }
}

class ShippingAddressFormState extends State<ShippingAddressForm> {
  final _nameCtrl = TextEditingController();
  final _addressCtrl = TextEditingController();
  final _postalCtrl = TextEditingController();
  final _cityCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();

  String? _nameError;
  String? _addressError;
  String? _postalError;
  String? _cityError;
  String? _phoneError;

  String get receiverName => _nameCtrl.text.trim();

  /// Rellena el formulario con los datos del último pedido del usuario.
  /// No pisa el contenido si el usuario ya ha empezado a escribir.
  void prefill(ShippingFormData data) {
    if (_nameCtrl.text.isNotEmpty || _addressCtrl.text.isNotEmpty) return;
    setState(() {
      _nameCtrl.text = data.receiverName;
      _addressCtrl.text = data.address;
      _postalCtrl.text = data.postalCode;
      _cityCtrl.text = data.city;
      _phoneCtrl.text = data.phone;
      _nameError = null;
      _addressError = null;
      _postalError = null;
      _cityError = null;
      _phoneError = null;
    });
    widget.onReceiverNameChanged?.call(data.receiverName);
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _addressCtrl.dispose();
    _postalCtrl.dispose();
    _cityCtrl.dispose();
    _phoneCtrl.dispose();
    super.dispose();
  }

  /// Valida todos los campos. Devuelve [ShippingFormData] o `null` si hay errores.
  ShippingFormData? validate(AppLocalizations l10n) {
    var valid = true;
    final name = _nameCtrl.text.trim();
    final address = _addressCtrl.text.trim();
    final postal = _postalCtrl.text.trim();
    final city = _cityCtrl.text.trim();
    final phone = _phoneCtrl.text.trim();

    setState(() {
      if (name.isEmpty) {
        _nameError = l10n.coFullNameRequired;
        valid = false;
      } else {
        _nameError = null;
      }
      if (address.isEmpty) {
        _addressError = l10n.coStreetRequired;
        valid = false;
      } else {
        _addressError = null;
      }
      if (postal.length < 4 || !RegExp(r'^\d+$').hasMatch(postal)) {
        _postalError = l10n.coPostalCodeInvalid;
        valid = false;
      } else {
        _postalError = null;
      }
      if (city.isEmpty) {
        _cityError = l10n.coCityRequired;
        valid = false;
      } else {
        _cityError = null;
      }
      if (phone.length < 6) {
        _phoneError = l10n.coPhoneInvalid;
        valid = false;
      } else {
        _phoneError = null;
      }
    });

    return valid
        ? ShippingFormData(
            receiverName: name,
            address: address,
            postalCode: postal,
            city: city,
            phone: phone,
          )
        : null;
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
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionHeader(
            context,
            l10n,
            Icons.local_shipping_outlined,
            AppColors.secondaryContainer,
            AppColors.secondary,
            l10n.coShippingTitle,
            l10n.coShippingSubtitle,
            badge: l10n.coFreeShippingTag,
          ),
          const SizedBox(height: 12),
          _field(
            context,
            _nameCtrl,
            l10n.coFullNameLabel,
            l10n.coFullNameHint,
            Icons.person_outlined,
            _nameError,
            autofillHints: const [AutofillHints.name],
            onChanged: (v) {
              if (_nameError != null) setState(() => _nameError = null);
              widget.onReceiverNameChanged?.call(v);
            },
          ),
          const SizedBox(height: 12),
          _field(
            context,
            _addressCtrl,
            l10n.coStreetLabel,
            l10n.coStreetHint,
            Icons.home_outlined,
            _addressError,
            autofillHints: const [AutofillHints.streetAddressLine1],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _field(
                  context,
                  _postalCtrl,
                  l10n.coPostalCodeLabel,
                  l10n.coPostalCodeHint,
                  Icons.markunread_mailbox_outlined,
                  _postalError,
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  autofillHints: const [AutofillHints.postalCode],
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _field(
                  context,
                  _cityCtrl,
                  l10n.coCityLabel,
                  l10n.coCityHint,
                  Icons.location_city_outlined,
                  _cityError,
                  autofillHints: const [AutofillHints.addressCity],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _field(
            context,
            _phoneCtrl,
            l10n.coPhoneLabel,
            l10n.coPhoneHint,
            Icons.call_outlined,
            _phoneError,
            keyboardType: TextInputType.phone,
            autofillHints: const [AutofillHints.telephoneNumber],
          ),
        ],
      ),
    );
  }

  Widget _sectionHeader(
    BuildContext context,
    AppLocalizations l10n,
    IconData icon,
    Color bg,
    Color fg,
    String title,
    String subtitle, {
    String? badge,
  }) {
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
              color: bg.withValues(alpha: 0.4),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 16, color: fg),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleSmall
                      ?.copyWith(fontWeight: FontWeight.w800),
                ),
                Text(
                  subtitle,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.onSurfaceVariant,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          if (badge != null)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: 2),
              decoration: BoxDecoration(
                color: AppColors.secondaryFixed,
                borderRadius: BorderRadius.circular(AppRadius.pill),
              ),
              child: Text(
                badge,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: AppColors.onSecondaryFixed,
                  fontWeight: FontWeight.w800,
                  fontSize: 12,
                ),
              ),
            ),
        ],
      ),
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
    List<TextInputFormatter>? inputFormatters,
    ValueChanged<String>? onChanged,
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
          onChanged: onChanged,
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
              borderRadius: BorderRadius.circular(AppRadius.sm),
              borderSide: BorderSide(color: AppColors.outlineVariant),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppRadius.sm),
              borderSide: BorderSide(color: AppColors.outlineVariant),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppRadius.sm),
              borderSide: const BorderSide(
                color: AppColors.primary,
                width: 1.4,
              ),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppRadius.sm),
              borderSide: const BorderSide(color: AppColors.error, width: 1.4),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppRadius.sm),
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
}
