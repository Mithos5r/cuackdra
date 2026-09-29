import 'package:cuackdra_ecommerce/l10n/app_localizations.dart';
import 'package:cuackdra_ecommerce/presentation/commons/widgets/password_strength_meter.dart';
import 'package:cuackdra_ecommerce/presentation/commons/widgets/validated_field.dart';
import 'package:flutter/material.dart';

class RegisterTab extends StatelessWidget {
  final TextEditingController nameCtrl;
  final TextEditingController emailCtrl;
  final TextEditingController passCtrl;
  final TextEditingController confirmCtrl;
  final bool obscurePass;
  final bool obscureConfirm;
  final VoidCallback onObscurePass;
  final VoidCallback onObscureConfirm;
  final List<PasswordRequirement> requirements;
  final bool repeatReady;
  final bool ready;
  final bool loading;
  final VoidCallback onFieldChanged;
  final VoidCallback onSubmit;
  final VoidCallback onGuest;
  final VoidCallback onGoogle;

  const RegisterTab({
    super.key,
    required this.nameCtrl,
    required this.emailCtrl,
    required this.passCtrl,
    required this.confirmCtrl,
    required this.obscurePass,
    required this.obscureConfirm,
    required this.onObscurePass,
    required this.onObscureConfirm,
    required this.requirements,
    required this.repeatReady,
    required this.ready,
    required this.loading,
    required this.onFieldChanged,
    required this.onSubmit,
    required this.onGuest,
    required this.onGoogle,
  });

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(20),
    );

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
      children: [
        // ── hero ──────────────────────────────────────────────
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                cs.surfaceContainerLowest,
                cs.surfaceContainerLow,
                cs.secondaryFixed,
              ],
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: cs.primaryContainer,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  Icons.person_add_outlined,
                  color: cs.primary,
                  size: 22,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l.authTitleRegister,
                      style: tt.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      l.authSubtitleRegister,
                      style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),

        // ── google ──────────────────────────────────────────────
        SizedBox(
          height: 48,
          child: OutlinedButton.icon(
            onPressed: loading ? null : onGoogle,
            icon: const Icon(Icons.g_mobiledata, size: 20),
            label: Text(l.authGoogleRegister),
            style: OutlinedButton.styleFrom(
              backgroundColor: cs.surfaceContainerLow,
              foregroundColor: cs.onSurface,
              side: BorderSide.none,
              shape: shape,
            ),
          ),
        ),
        const SizedBox(height: 16),

        // ── divider ────────────────────────────────────────────
        Row(
          children: [
            Expanded(child: Divider(color: cs.outline)),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Text(
                l.authOrEmail,
                style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
              ),
            ),
            Expanded(child: Divider(color: cs.outline)),
          ],
        ),
        const SizedBox(height: 16),

        // ── fields ─────────────────────────────────────────────
        ValidatedField(
          label: l.authCollectorName,
          icon: Icons.badge_outlined,
          controller: nameCtrl,
          onChanged: (_) => onFieldChanged(),
          autofillHints: const [AutofillHints.name],
        ),
        const SizedBox(height: 12),
        ValidatedField(
          label: l.email,
          icon: Icons.mail_outline,
          controller: emailCtrl,
          onChanged: (_) => onFieldChanged(),
          autofillHints: const [AutofillHints.email, AutofillHints.newUsername],
        ),
        const SizedBox(height: 12),
        ValidatedField(
          label: l.password,
          icon: Icons.lock_outline,
          obscure: obscurePass,
          onObscureToggle: onObscurePass,
          controller: passCtrl,
          onChanged: (_) => onFieldChanged(),
          autofillHints: const [AutofillHints.newPassword],
        ),

        // ── strength meter ─────────────────────────────────────
        const SizedBox(height: 8),
        PasswordStrengthMeter(
          password: passCtrl.text,
          title: l.strengthTitle,
          emptyLabel: l.strengthEmpty,
          weakLabel: l.strengthWeak,
          mediumLabel: l.strengthMedium,
          strongLabel: l.strengthStrongRegister,
          requirements: requirements,
        ),
        const SizedBox(height: 12),

        // ── confirm ─────────────────────────────────────────────
        ValidatedField(
          label: l.authRepeatPassword,
          icon: Icons.lock_outline,
          obscure: obscureConfirm,
          onObscureToggle: onObscureConfirm,
          controller: confirmCtrl,
          onChanged: (_) => onFieldChanged(),
          // Fuera del grupo de Autofill: el gestor no debe rellenar aquí.
          autofillHints: const [],
          textInputAction: TextInputAction.done,
          onSubmitted: ready && !loading ? (_) => onSubmit() : null,
          status: confirmCtrl.text.isNotEmpty
              ? (repeatReady ? FieldStatus.valid : FieldStatus.invalid)
              : FieldStatus.pristine,
          badgeText: repeatReady ? l.matchBadge : null,
          errorText: confirmCtrl.text.isNotEmpty && !repeatReady
              ? l.cpMatchFeedbackKo
              : null,
        ),
        const SizedBox(height: 24),

        // ── submit ─────────────────────────────────────────────
        SizedBox(
          height: 48,
          child: FilledButton(
            onPressed: ready ? onSubmit : null,
            style: FilledButton.styleFrom(
              backgroundColor: cs.primaryContainer,
              foregroundColor: cs.onPrimaryContainer,
              shape: shape,
            ),
            child: loading
                ? SizedBox(
                    height: 22,
                    width: 22,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: cs.onPrimaryContainer,
                    ),
                  )
                : Text(l.registerSubmit),
          ),
        ),
        const SizedBox(height: 16),

        // ── guest ──────────────────────────────────────────────
        SizedBox(
          height: 48,
          child: OutlinedButton(
            onPressed: loading ? null : onGuest,
            style: OutlinedButton.styleFrom(
              backgroundColor: cs.surfaceContainerLow,
              foregroundColor: cs.onSurface,
              side: BorderSide.none,
              shape: shape,
            ),
            child: Text(l.continueAsGuest),
          ),
        ),
        const SizedBox(height: 24),
        Text(
          l.authSecureFooter,
          style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
