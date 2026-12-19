import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import '../../../core/theme/app_tokens.dart';
import '../../../core/theme/app_colors.dart';

/// Controlador opcional para el [OtpField]: permite limpiarlo desde fuera.
class OtpFieldController {
  _OtpFieldState? _state;

  /// Vacía todas las casillas y mueve el foco a la primera.
  void clear() => _state?.clear();
}

/// Campo OTP nomérico (V3): casillas con auto-avance, retroceso y pegado
/// de código completo desde el portapapeles.
class OtpField extends StatefulWidget {
  final int length;
  final ValueChanged<String> onChanged;
  final OtpFieldController? controller;
  final bool autofocus;

  /// Permite que el sistema inserte el código de un SMS de una vez (iOS y
  /// Android con `AutofillHints.oneTimeCode`). La primera casilla relaja
  /// `maxLength` para que el código completo quepa y `_onDigitChanged` lo
  /// reparte entre las casillas.
  final bool enableAutofill;

  /// Se dispara al enviar el código con el teclado (última casilla o Enter).
  final ValueChanged<String>? onSubmitted;

  const OtpField({
    super.key,
    this.length = 6,
    required this.onChanged,
    this.controller,
    this.autofocus = true,
    this.enableAutofill = true,
    this.onSubmitted,
  });

  @override
  State<OtpField> createState() => _OtpFieldState();
}

class _OtpFieldState extends State<OtpField> {
  late final List<TextEditingController> _controllers;
  late final List<FocusNode> _focusNodes;

  @override
  void initState() {
    super.initState();
    _controllers = List.generate(widget.length, (_) => TextEditingController());
    _focusNodes = List.generate(widget.length, (_) => FocusNode());
    widget.controller?._state = this;
  }

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    for (final f in _focusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  String get code => _controllers.map((c) => c.text).join();

  void clear() {
    for (final c in _controllers) {
      c.clear();
    }
    if (_focusNodes.isNotEmpty) {
      _focusNodes.first.requestFocus();
    }
    widget.onChanged('');
  }

  void _emit() => widget.onChanged(code);

  void _onDigitChanged(int index, String raw) {
    if (_controllers.isEmpty ||
        index < 0 ||
        index >= _controllers.length) {
      return;
    }
    if (raw.length > 1) {
      final digits = raw.replaceAll(RegExp(r'[^0-9]'), '');
      for (var i = 0; i < digits.length && index + i < widget.length; i++) {
        _controllers[index + i].text = digits[i];
      }
      final last = (index + digits.length - 1)
          .clamp(0, widget.length - 1)
          .toInt();
      if (last < widget.length - 1) {
        _focusNodes[last + 1].requestFocus();
      } else {
        _focusNodes[last].unfocus();
      }
    } else if (raw.isEmpty) {
      if (index > 0 && _controllers[index].text.isEmpty) {
        _focusNodes[index - 1].requestFocus();
      }
    } else if (index < widget.length - 1) {
      _focusNodes[index + 1].requestFocus();
    } else {
      _focusNodes[index].unfocus();
    }
    _emit();
  }

  @override
  Widget build(BuildContext context) {
    final digitStyle = Theme.of(context).textTheme.headlineMedium
        ?.copyWith(color: AppColors.onSurface, fontWeight: FontWeight.w800);

    return Row(
      children: [
        for (var i = 0; i < widget.length; i++) ...[
          if (i == widget.length ~/ 2) ...[
            const SizedBox(width: 8),
            Container(
              width: 3.5,
              height: 3.5,
              decoration: const BoxDecoration(
                color: AppColors.outlineVariant,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 8),
          ] else if (i > 0) ...[
            const SizedBox(width: 8),
          ],
          Expanded(
            child: _DigitBox(index: i, textStyle: digitStyle, field: this),
          ),
        ],
      ],
    );
  }
}

class _DigitBox extends StatelessWidget {
  final int index;
  final TextStyle? textStyle;
  final _OtpFieldState field;

  const _DigitBox({
    required this.index,
    required this.textStyle,
    required this.field,
  });

  @override
  Widget build(BuildContext context) {
    final isFirst = index == 0;
    final isLast = index == field.widget.length - 1;
    return SizedBox(
      height: 58,
      child: TextField(
        controller: field._controllers[index],
        focusNode: field._focusNodes[index],
        autofocus: isFirst && field.widget.autofocus,
        maxLength: isFirst && field.widget.enableAutofill
            ? field.widget.length
            : 1,
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        textInputAction: isLast ? TextInputAction.done : TextInputAction.next,
        autofillHints: isFirst && field.widget.enableAutofill
            ? const [AutofillHints.oneTimeCode]
            : null,
        style: textStyle,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        decoration: InputDecoration(
          counterText: '',
          filled: true,
          fillColor: AppColors.surfaceContainerLowest,
          contentPadding: EdgeInsets.zero,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(AppRadius.sm),
            borderSide: BorderSide(
              color: AppColors.outlineVariant.withValues(alpha: 0.45),
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(AppRadius.sm),
            borderSide: BorderSide(color: AppColors.primary, width: 1.6),
          ),
        ),
        onChanged: (value) => field._onDigitChanged(index, value),
        onSubmitted: isLast ? field.widget.onSubmitted : null,
      ),
    );
  }
}
