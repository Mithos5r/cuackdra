import 'package:cuackdra_ecommerce/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';
import '../../../../core/theme/app_tokens.dart';

class VerifyCountdownCard extends StatelessWidget {
  final String countdownText;
  final int secondsLeft;
  final VoidCallback onResend;
  final bool canResend;

  const VerifyCountdownCard({
    super.key,
    required this.countdownText,
    required this.secondsLeft,
    required this.onResend,
    required this.canResend,
  });

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: cs.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: cs.outlineVariant.withValues(alpha: 0.3)),
      ),
      child: Column(
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.timer_outlined, size: 18, color: cs.primary),
              const SizedBox(width: 6),
              Text(
                l.verifyExpiresIn(countdownText),
                style: tt.bodySmall?.copyWith(
                  color: secondsLeft <= 30 ? cs.error : cs.onSurfaceVariant,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                l.verifyNotReceived,
                style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
              ),
              const SizedBox(width: 4),
              TextButton(
                onPressed: canResend ? onResend : null,
                style: TextButton.styleFrom(
                  foregroundColor: canResend ? cs.primary : cs.onSurfaceVariant,
                  visualDensity: VisualDensity.compact,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  minimumSize: const Size(0, 44),
                  textStyle: tt.bodySmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                child: Text(l.verifyResend),
              ),
            ],
          ),
          const SizedBox(height: 2),
          Text(
            l.verifySpamHint,
            style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}
