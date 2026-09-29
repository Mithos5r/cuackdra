import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../l10n/app_localizations.dart';

enum FieldStatus { pristine, valid, invalid }

/// Campo de texto con validación en vivo (V3): borde emerald/error según
/// estado, anillo de foco, icono de estado trailing, badge "Válido" y mensaje
/// de error bajo el campo.
class ValidatedField extends StatefulWidget {
  final TextEditingController controller;
  final String label;
  final IconData? icon;
  final String? hint;
  final FieldStatus status;
  final String? errorText;
  final String? badgeText;
  final bool obscure;
  final VoidCallback? onObscureToggle;
  final ValueChanged<String> onChanged;
  final TextInputType? keyboardType;
  final TextInputAction textInputAction;
  final bool enabled;
  final TextStyle? textStyle;

  /// Pistas de Autofill del campo (p. ej. `AutofillHints.email`). El primer
  /// elemento es el que Flutter usa para inferir el teclado, por eso en un
  /// email el `AutofillHints.email` debe ir antes que el de usuario. Pasar una
  /// lista vacía deja el campo fuera del grupo de Autofill (confirmaciones de
  /// contraseña).
  final Iterable<String>? autofillHints;
  final ValueChanged<String>? onSubmitted;

  const ValidatedField({
    super.key,
    required this.controller,
    required this.label,
    this.icon,
    this.hint,
    this.status = FieldStatus.pristine,
    this.errorText,
    this.badgeText,
    this.obscure = false,
    this.onObscureToggle,
    required this.onChanged,
    this.keyboardType,
    this.textInputAction = TextInputAction.next,
    this.enabled = true,
    this.textStyle,
    this.autofillHints,
    this.onSubmitted,
  });

  @override
  State<ValidatedField> createState() => _ValidatedFieldState();
}

class _ValidatedFieldState extends State<ValidatedField> {
  final FocusNode _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final focused = _focusNode.hasFocus;
    final status = widget.status;
    final showBadge = status == FieldStatus.valid && widget.badgeText != null;
    final showError = status == FieldStatus.invalid && widget.errorText != null;

    BorderSide borderSide;
    Color containerColor = AppColors.surfaceContainerLowest;

    if (!widget.enabled) {
      borderSide = const BorderSide(color: AppColors.surfaceContainerHigh);
      containerColor = AppColors.surfaceContainerLow;
    } else if (status == FieldStatus.valid) {
      borderSide = BorderSide(
        color: focused ? AppColors.primary : AppColors.emerald,
        width: focused ? 1.6 : 1.4,
      );
    } else if (status == FieldStatus.invalid) {
      borderSide = BorderSide(
        color: focused ? AppColors.error : AppColors.error,
        width: focused ? 1.6 : 1.4,
      );
    } else {
      borderSide = focused
          ? BorderSide(color: AppColors.primary, width: 1.6)
          : BorderSide(color: AppColors.outlineVariant.withValues(alpha: 0.45));
    }

    final statusIcon = switch (status) {
      FieldStatus.valid => Icon(
        Icons.check_circle,
        size: 18,
        color: AppColors.emerald,
      ),
      FieldStatus.invalid => Icon(
        Icons.error,
        size: 18,
        color: AppColors.error,
      ),
      FieldStatus.pristine => null,
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              child: Text(
                widget.label,
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: AppColors.onSurface,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            if (showBadge)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: AppColors.emeraldSoft,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.check_circle,
                      size: 12,
                      color: AppColors.emeraldText,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      widget.badgeText!,
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: AppColors.emeraldText,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
        const SizedBox(height: 8),
        AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: containerColor,
            borderRadius: BorderRadius.circular(18),
            border: Border.fromBorderSide(borderSide),
            boxShadow: const [
              BoxShadow(
                color: Color(0x0A1E293B),
                blurRadius: 6,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            children: [
              if (widget.icon != null) ...[
                const SizedBox(width: 16),
                Icon(widget.icon, size: 20, color: AppColors.onSurfaceVariant),
              ],
              Expanded(
                child: TextField(
                  controller: widget.controller,
                  focusNode: _focusNode,
                  enabled: widget.enabled,
                  obscureText: widget.obscure,
                  keyboardType: widget.keyboardType,
                  autofillHints: widget.autofillHints,
                  textInputAction: widget.textInputAction,
                  style:
                      widget.textStyle ??
                      Theme.of(context).textTheme.bodyMedium
                          ?.copyWith(color: AppColors.onSurface),
                  decoration: InputDecoration(
                    isDense: true,
                    hintText: widget.hint,
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: widget.icon == null ? 16 : 14,
                      vertical: 14,
                    ),
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                  ),
                  onChanged: widget.onChanged,
                  onSubmitted: widget.onSubmitted,
                ),
              ),
              if (statusIcon != null)
                Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: statusIcon,
                ),
              if (widget.onObscureToggle != null)
                Padding(
                  padding: const EdgeInsets.only(right: 6),
                  child: IconButton(
                    onPressed: widget.onObscureToggle,
                    icon: Icon(
                      widget.obscure ? Icons.visibility : Icons.visibility_off,
                      size: 20,
                      color: AppColors.outline,
                    ),
                    tooltip: AppLocalizations.of(context).showPassword,
                    visualDensity: VisualDensity.compact,
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(
                      minWidth: 40,
                      minHeight: 40,
                    ),
                  ),
                ),
            ],
          ),
        ),
        if (showError) ...[
          const SizedBox(height: 6),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Text(
              widget.errorText!,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppColors.error,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ],
    );
  }
}
