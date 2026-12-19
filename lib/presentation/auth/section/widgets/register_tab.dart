import 'package:cuackdra_ecommerce/l10n/app_localizations.dart';
import 'package:cuackdra_ecommerce/presentation/commons/widgets/password_strength_meter.dart';
import 'package:cuackdra_ecommerce/presentation/commons/widgets/validated_field.dart';
import 'package:material_ui/material_ui.dart';
import '../../../../core/theme/app_tokens.dart';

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

  /// Se evalúan dentro del `ListenableBuilder` para no reconstruir el
  /// formulario completo en cada pulsación de teclado.
  final bool Function() isReady;
  final bool Function() isRepeatReady;
  final bool loading;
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
    required this.isReady,
    required this.isRepeatReady,
    required this.loading,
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
      borderRadius: BorderRadius.circular(AppRadius.lg),
    );

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
      children: [
        // ── hero ──────────────────────────────────────────────
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.md),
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
                  borderRadius: BorderRadius.circular(AppRadius.sm),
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
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              child: Text(
                l.authOrEmail,
                style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
              ),
            ),
            Expanded(child: Divider(color: cs.outline)),
          ],
        ),
        const SizedBox(height: 16),

        // ── fields + strength + submit: solo se reconstruyen al escribir ──
        ListenableBuilder(
          listenable: Listenable.merge([
            nameCtrl,
            emailCtrl,
            passCtrl,
            confirmCtrl,
          ]),
          builder: (context, _) {
            final repeatReady = isRepeatReady();
            final ready = isReady() && !loading;
            final confirmHasText = confirmCtrl.text.isNotEmpty;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ValidatedField(
                  label: l.authCollectorName,
                  icon: Icons.badge_outlined,
                  controller: nameCtrl,
                  onChanged: (_) {},
                  autofillHints: const [AutofillHints.name],
                ),
                const SizedBox(height: 12),
                ValidatedField(
                  label: l.email,
                  icon: Icons.mail_outline,
                  controller: emailCtrl,
                  onChanged: (_) {},
                  autofillHints: const [
                    AutofillHints.email,
                    AutofillHints.newUsername,
                  ],
                ),
                const SizedBox(height: 12),
                ValidatedField(
                  label: l.password,
                  icon: Icons.lock_outline,
                  obscure: obscurePass,
                  onObscureToggle: onObscurePass,
                  controller: passCtrl,
                  onChanged: (_) {},
                  autofillHints: const [AutofillHints.newPassword],
                ),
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
                ValidatedField(
                  label: l.authRepeatPassword,
                  icon: Icons.lock_outline,
                  obscure: obscureConfirm,
                  onObscureToggle: onObscureConfirm,
                  controller: confirmCtrl,
                  onChanged: (_) {},
                  // Fuera del grupo de Autofill: el gestor no debe rellenar aquí.
                  autofillHints: const [],
                  textInputAction: TextInputAction.done,
                  onSubmitted: ready ? (_) => onSubmit() : null,
                  status: confirmHasText
                      ? (repeatReady
                          ? FieldStatus.valid
                          : FieldStatus.invalid)
                      : FieldStatus.pristine,
                  badgeText: repeatReady ? l.matchBadge : null,
                  errorText: confirmHasText && !repeatReady
                      ? l.cpMatchFeedbackKo
                      : null,
                ),
                const SizedBox(height: 24),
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
              ],
            );
          },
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
