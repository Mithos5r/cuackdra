import 'package:cuackdra_ecommerce/domain/password_change_exception.dart';
import 'package:cuackdra_ecommerce/l10n/app_localizations.dart';
import 'package:cuackdra_ecommerce/presentation/change_password/section/widgets/change_password_hero_card.dart';
import 'package:cuackdra_ecommerce/presentation/change_password/section/widgets/change_password_success_view.dart';
import 'package:cuackdra_ecommerce/presentation/change_password/section/widgets/sessions_info_card.dart';
import 'package:cuackdra_ecommerce/presentation/commons/widgets/cuackdra/screen_app_bar.dart';
import 'package:cuackdra_ecommerce/presentation/commons/widgets/password_strength_meter.dart';
import 'package:cuackdra_ecommerce/presentation/commons/widgets/validated_field.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/app_tokens.dart';
import 'riverpod/change_password_provider.dart';

class ChangePasswordContent extends ConsumerStatefulWidget {
  const ChangePasswordContent({super.key});

  @override
  ConsumerState<ChangePasswordContent> createState() =>
      _ChangePasswordContentState();
}

class _ChangePasswordContentState extends ConsumerState<ChangePasswordContent> {
  final _currentCtrl = TextEditingController();
  final _newCtrl = TextEditingController();
  final _repeatCtrl = TextEditingController();
  bool _obscureCurrent = true;
  bool _obscureNew = true;
  bool _obscureRepeat = true;

  // ── helpers ────────────────────────────────────────────────────────
  bool get _hasNewContent =>
      _newCtrl.text.isNotEmpty && _repeatCtrl.text.isNotEmpty;

  bool get _newPassesLocal =>
      _newCtrl.text.length >= 8 &&
      RegExp(r'[A-Z]').hasMatch(_newCtrl.text) &&
      RegExp(r'[\d\W_]').hasMatch(_newCtrl.text);

  bool get _newDiffersFromCurrent =>
      _newCtrl.text.isNotEmpty && _newCtrl.text != _currentCtrl.text;

  bool get _repeatMatches => _repeatCtrl.text == _newCtrl.text;

  List<PasswordRequirement> get _requirements {
    final l = AppLocalizations.of(context);
    return [
      PasswordRequirement(label: l.reqMinLength, isMet: (p) => p.length >= 8),
      PasswordRequirement(
        label: l.reqUppercase,
        isMet: (p) => RegExp(r'[A-Z]').hasMatch(p),
      ),
      PasswordRequirement(
        label: l.reqNumberSymbol,
        isMet: (p) => RegExp(r'[\d\W_]').hasMatch(p),
      ),
      PasswordRequirement(
        label: l.reqDifferentCurrent,
        isMet: (p) => p.isNotEmpty && p != _currentCtrl.text,
      ),
    ];
  }

  // ── submit ────────────────────────────────────────────────────────
  Future<void> _submit() async {
    final l = AppLocalizations.of(context);

    if (_currentCtrl.text.trim().isEmpty) {
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(SnackBar(content: Text(l.cpCurrentRequired)));
      return;
    }
    if (!_newPassesLocal || !_newDiffersFromCurrent || !_repeatMatches) {
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(SnackBar(content: Text(l.errCheckFields)));
      return;
    }

    await ref
        .read(changePasswordProvider.notifier)
        .change(currentPassword: _currentCtrl.text, newPassword: _newCtrl.text);
  }

  void _showError(PasswordChangeError reason) {
    final l = AppLocalizations.of(context);
    String msg;
    switch (reason) {
      case PasswordChangeError.invalidCurrentPassword:
        msg = l.cpErrorCurrentInvalid;
      case PasswordChangeError.policy:
        msg = l.cpErrorPolicy;
      case PasswordChangeError.tooManyAttempts:
        msg = l.cpErrorGeneric;
      case PasswordChangeError.unknown:
        msg = l.cpErrorGeneric;
    }
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(SnackBar(content: Text(msg)));
    ref.read(changePasswordProvider.notifier).clearError();
  }

  @override
  void dispose() {
    _currentCtrl.dispose();
    _newCtrl.dispose();
    _repeatCtrl.dispose();
    super.dispose();
  }

  // ── build ─────────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final state = ref.watch(changePasswordProvider);

    // react to side-effects
    ref.listen<ChangePasswordState>(changePasswordProvider, (prev, cur) {
      if (cur.error != null) _showError(cur.error!);
      if (cur.phase == ChangePasswordPhase.success) {
        // Contraseña cambiada: se cierra el grupo de Autofill con guardado
        // para que el sistema ofrezca actualizar la credencial.
        TextInput.finishAutofillContext();
        ScaffoldMessenger.of(context)
          ..clearSnackBars()
          ..showSnackBar(SnackBar(content: Text(l.cpSuccessTitle)));
      }
    });

    if (state.phase == ChangePasswordPhase.success) {
      return const ChangePasswordSuccessView();
    }

    final filledBtnShape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppRadius.lg),
    );

    return Scaffold(
      appBar: CuackdraAppBar(
        title: l.cpHeroTitle,
        subtitle: l.cpAppBarSubtitle,
      ),
      body: ListView(
        padding: const EdgeInsets.only(top: 8, left: 16, right: 16, bottom: 32),
        children: [
          // ── hero ──────────────────────────────────────────────────
          const ChangePasswordHeroCard(),
          const SizedBox(height: 28),

          // ── form ──────────────────────────────────────────────────
          AutofillGroup(
            onDisposeAction: AutofillContextAction.cancel,
            // Cada carácter reconstruye solo el formulario, no la pantalla
            // completa: los controllers notifican a este builder.
            child: ListenableBuilder(
              listenable: Listenable.merge([
                _currentCtrl,
                _newCtrl,
                _repeatCtrl,
              ]),
              builder: (context, _) {
                final hasNewContent = _hasNewContent;
                final repeatMatches = _repeatMatches;
                return Column(
                  children: [
                    ValidatedField(
                      label: l.cpCurrentPassword,
                      icon: Icons.lock_outline,
                      obscure: _obscureCurrent,
                      onObscureToggle: () =>
                          setState(() => _obscureCurrent = !_obscureCurrent),
                      controller: _currentCtrl,
                      onChanged: (_) {},
                      autofillHints: const [AutofillHints.password],
                    ),
                    const SizedBox(height: 20),
                    ValidatedField(
                      label: l.cpNewPassword,
                      icon: Icons.lock_reset,
                      obscure: _obscureNew,
                      onObscureToggle: () =>
                          setState(() => _obscureNew = !_obscureNew),
                      controller: _newCtrl,
                      onChanged: (_) {},
                      autofillHints: const [AutofillHints.newPassword],
                    ),
                    const SizedBox(height: 12),
                    PasswordStrengthMeter(
                      password: _newCtrl.text,
                      title: l.strengthTitle,
                      emptyLabel: l.strengthEmpty,
                      weakLabel: l.strengthWeak,
                      mediumLabel: l.strengthMedium,
                      strongLabel: l.strengthStrongRecommended,
                      requirements: _requirements,
                    ),
                    const SizedBox(height: 24),
                    ValidatedField(
                      label: l.cpRepeatPassword,
                      icon: Icons.lock_outline,
                      obscure: _obscureRepeat,
                      onObscureToggle: () =>
                          setState(() => _obscureRepeat = !_obscureRepeat),
                      controller: _repeatCtrl,
                      onChanged: (_) {},
                      // Fuera del grupo de Autofill: el gestor no debe rellenar
                      // aquí.
                      autofillHints: const [],
                      textInputAction: TextInputAction.done,
                      onSubmitted: (_) => _submit(),
                      status: hasNewContent
                          ? (repeatMatches
                              ? FieldStatus.valid
                              : FieldStatus.invalid)
                          : FieldStatus.pristine,
                      badgeText: repeatMatches ? l.matchBadge : null,
                      errorText: hasNewContent && !repeatMatches
                          ? l.cpMatchFeedbackKo
                          : null,
                    ),
                    const SizedBox(height: 32),
                  ],
                );
              },
            ),
          ),

          // ── sessions info ─────────────────────────────────────────
          const SessionsInfoCard(),
          const SizedBox(height: 32),

          // ── buttons ───────────────────────────────────────────────
          SizedBox(
            height: 48,
            child: FilledButton(
              onPressed: state.loading ? null : _submit,
              style: FilledButton.styleFrom(
                backgroundColor: cs.primaryContainer,
                foregroundColor: cs.onPrimaryContainer,
                shape: filledBtnShape,
              ),
              child: state.loading
                  ? SizedBox(
                      height: 22,
                      width: 22,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: cs.onPrimaryContainer,
                      ),
                    )
                  : Text(l.cpSubmit),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 48,
            child: OutlinedButton(
              onPressed: state.loading ? null : () => context.pop(),
              style: OutlinedButton.styleFrom(
                backgroundColor: cs.surfaceContainerLow,
                foregroundColor: cs.onSurface,
                side: BorderSide.none,
                shape: filledBtnShape,
              ),
              child: Text(l.cpCancel),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            l.authSecureFooter,
            style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
