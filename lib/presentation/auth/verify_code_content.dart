import 'dart:async';

import 'package:cuackdra_ecommerce/core/router/app_router.dart';
import 'package:cuackdra_ecommerce/data/repositories/app_repository.dart';
import 'package:cuackdra_ecommerce/l10n/app_localizations.dart';
import 'package:cuackdra_ecommerce/presentation/auth/section/widgets/verify_countdown_card.dart';
import 'package:cuackdra_ecommerce/presentation/auth/section/widgets/verify_email_card.dart';
import 'package:cuackdra_ecommerce/presentation/commons/widgets/cuackdra/screen_app_bar.dart';
import 'package:cuackdra_ecommerce/presentation/commons/widgets/otp_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'riverpod/auth_provider.dart' show AuthMode;
import 'riverpod/verify_code_provider.dart';

class VerifyCodeContent extends ConsumerStatefulWidget {
  const VerifyCodeContent({required this.email, super.key});

  final String email;

  @override
  ConsumerState<VerifyCodeContent> createState() => _VerifyCodeContentState();
}

class _VerifyCodeContentState extends ConsumerState<VerifyCodeContent> {
  static const int _codeLength = 8;

  final OtpFieldController _otpCtrl = OtpFieldController();
  Timer? _timer;
  int _secondsLeft = 120;
  String _otpCode = '';

  String get _maskedEmail {
    final parts = widget.email.split('@');
    if (parts.length != 2 || parts[0].length < 2) return widget.email;
    final name = parts[0];
    final masked = '${name[0]}${'•' * (name.length - 1)}@${parts[1]}';
    return masked;
  }

  String get _countdownText {
    final m = _secondsLeft ~/ 60;
    final s = _secondsLeft % 60;
    return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();
    _secondsLeft = 120;
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (_secondsLeft <= 0) {
        t.cancel();
      } else {
        setState(() => _secondsLeft--);
      }
    });
  }

  void _submit() {
    final pending = ref.read(pendingRegistrationProvider);
    final code = _otpCode;
    if (code.length < _codeLength || pending == null) return;
    ref.read(verifyCodeProvider.notifier).setLoading(true);
    ref
        .read(appRepositoryProvider)
        .finishRegistration(registerToken: pending.registerToken, code: code)
        .then((_) {
          ref.read(verifyCodeProvider.notifier).markSuccess();
        })
        .catchError((_) {
          ref.read(verifyCodeProvider.notifier).setError();
        })
        .whenComplete(() {
          if (mounted) ref.read(verifyCodeProvider.notifier).setLoading(false);
        });
  }

  Future<void> _resend() async {
    final pending = ref.read(pendingRegistrationProvider);
    if (pending == null) return;
    ref.read(verifyCodeProvider.notifier).setLoading(true);
    try {
      final token = await ref
          .read(appRepositoryProvider)
          .register(
            email: pending.email,
            password: pending.password,
            name: pending.name,
          );
      ref
          .read(pendingRegistrationProvider.notifier)
          .state = PendingRegistration(
        email: pending.email,
        password: pending.password,
        name: pending.name,
        registerToken: token,
      );
      // Al reenviar, el token queda guardado en pending — el usuario al
      // hacer submit se usa el mismo pending.
      _otpCtrl.clear();
      _otpCode = '';
      if (mounted) setState(() {});
      _startTimer();
    } catch (_) {
      // silenciar — el usuario puede reintentar
    } finally {
      if (mounted) ref.read(verifyCodeProvider.notifier).setLoading(false);
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  // ── build ─────────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final state = ref.watch(verifyCodeProvider);

    ref.listen<VerifyCodeState>(verifyCodeProvider, (prev, cur) {
      if (cur.error != null) {
        ScaffoldMessenger.of(context)
          ..clearSnackBars()
          ..showSnackBar(SnackBar(content: Text(l.verifyCodeInvalid)));
        ref.read(verifyCodeProvider.notifier).clearError();
      }
      if (cur.phase == VerifyCodePhase.success) {
        // La cuenta ya está verificada: aquí sí se cierra el grupo de
        // Autofill para que el sistema ofrezca guardar la nueva credencial.
        TextInput.finishAutofillContext();
        ScaffoldMessenger.of(context)
          ..clearSnackBars()
          ..showSnackBar(SnackBar(content: Text(l.verifySuccess)));
        ref.read(pendingRegistrationProvider.notifier).state = null;
        context.go(AppRoutes.home);
      }
    });

    final btnShape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(20),
    );

    final codeComplete = _otpCode.length >= _codeLength;
    final canResend = _secondsLeft <= 0 && !state.loading;

    return Scaffold(
      appBar: CuackdraAppBar(title: l.verifyTitle, subtitle: l.clubCuackdra),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        children: [
          const SizedBox(height: 12),

          // ── email info card ───────────────────────────────────────
          VerifyEmailCard(
            maskedEmail: _maskedEmail,
            onEdit: () => context.go(AppRoutes.auth, extra: AuthMode.register),
          ),
          const SizedBox(height: 28),

          // ── otp field ─────────────────────────────────────────────
          AutofillGroup(
            // La primera casilla lleva `AutofillHints.oneTimeCode`, para que
            // iOS/Android inserten de una vez el código que llega por SMS.
            child: Center(
              child: OtpField(
                length: _codeLength,
                controller: _otpCtrl,
                autofocus: false,
                onChanged: (code) => setState(() => _otpCode = code),
                onSubmitted: codeComplete ? (_) => _submit() : null,
              ),
            ),
          ),
          const SizedBox(height: 4),
          Center(
            child: Text(
              codeComplete ? l.verifyReady : l.verifyIncomplete,
              style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
            ),
          ),
          const SizedBox(height: 16),

          // ── countdown + resend card ───────────────────────────────
          VerifyCountdownCard(
            countdownText: _countdownText,
            secondsLeft: _secondsLeft,
            onResend: _resend,
            canResend: canResend,
          ),
          const SizedBox(height: 32),

          // ── submit ────────────────────────────────────────────────
          SizedBox(
            height: 48,
            child: FilledButton(
              onPressed: state.loading || !codeComplete ? null : _submit,
              style: FilledButton.styleFrom(
                backgroundColor: cs.primaryContainer,
                foregroundColor: cs.onPrimaryContainer,
                shape: btnShape,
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
                  : Text(l.verifySubmit),
            ),
          ),
          const SizedBox(height: 12),

          // ── cancel ────────────────────────────────────────────────
          SizedBox(
            height: 48,
            child: OutlinedButton(
              onPressed: state.loading
                  ? null
                  : () {
                      ref.read(pendingRegistrationProvider.notifier).state =
                          null;
                      context.go(AppRoutes.auth);
                    },
              style: OutlinedButton.styleFrom(
                backgroundColor: cs.surfaceContainerLow,
                foregroundColor: cs.onSurface,
                side: BorderSide.none,
                shape: btnShape,
              ),
              child: Text(l.verifyCancel),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            l.authSecureFooter,
            style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
