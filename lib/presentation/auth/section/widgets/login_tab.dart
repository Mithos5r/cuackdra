import 'package:cuackdra_ecommerce/l10n/app_localizations.dart';
import 'package:cuackdra_ecommerce/presentation/commons/widgets/validated_field.dart';
import 'package:material_ui/material_ui.dart';
import '../../../../core/theme/app_tokens.dart';

class LoginTab extends StatelessWidget {
  final TextEditingController emailCtrl;
  final TextEditingController passCtrl;
  final bool obscure;
  final VoidCallback onObscure;

  /// Se evalúa dentro del `ListenableBuilder` para no reconstruir la pantalla
  /// completa en cada pulsación de teclado.
  final bool Function() isReady;
  final bool loading;
  final VoidCallback onSubmit;
  final VoidCallback onGuest;
  final VoidCallback onGoogle;

  const LoginTab({
    super.key,
    required this.emailCtrl,
    required this.passCtrl,
    required this.obscure,
    required this.onObscure,
    required this.isReady,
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
                child: Icon(Icons.login, color: cs.primary, size: 22),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l.authTitleLogin,
                      style: tt.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      l.authSubtitleLogin,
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
            label: Text(l.authGoogleLogin),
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

        // ── fields + submit: solo se reconstruyen al escribir ───
        ListenableBuilder(
          listenable: Listenable.merge([emailCtrl, passCtrl]),
          builder: (context, _) {
            final ready = isReady() && !loading;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ValidatedField(
                  label: l.email,
                  icon: Icons.mail_outline,
                  controller: emailCtrl,
                  onChanged: (_) {},
                  autofillHints: const [
                    AutofillHints.email,
                    AutofillHints.username,
                  ],
                ),
                const SizedBox(height: 12),
                ValidatedField(
                  label: l.password,
                  icon: Icons.lock_outline,
                  obscure: obscure,
                  onObscureToggle: onObscure,
                  controller: passCtrl,
                  onChanged: (_) {},
                  autofillHints: const [AutofillHints.password],
                  textInputAction: TextInputAction.done,
                  onSubmitted: ready ? (_) => onSubmit() : null,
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
                        : Text(l.loginSubmit),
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
