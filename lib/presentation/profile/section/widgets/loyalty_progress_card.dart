import 'package:cuackdra_ecommerce/core/theme/app_colors.dart';
import 'package:cuackdra_ecommerce/core/theme/app_theme.dart';
import 'package:cuackdra_ecommerce/domain/profile_domain.dart';
import 'package:cuackdra_ecommerce/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';
import '../../../../core/theme/app_tokens.dart';

/// Tarjeta de progreso del rango Cuackdra (V3): barra de progreso + texto de
/// puntos acumulados y cuántos faltan para el siguiente rango.
class LoyaltyProgressCard extends StatelessWidget {
  final LoyaltyCardDomain loyalty;
  final String levelLabel;

  const LoyaltyProgressCard({
    super.key,
    required this.loyalty,
    required this.levelLabel,
  });

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    final cuacks = loyalty.cuacksAvailable;
    final cuacksTarget = loyalty.cuacksTarget;
    final percent = (loyalty.progress * 100).round();
    final remaining = cuacksTarget - cuacks;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(AppRadius.sm),
        border: Border.all(color: AppColors.warmBorder),
        boxShadow: AppTheme.cardShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l.pdRangeLabel,
            style: tt.titleSmall?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: loyalty.progress,
              minHeight: 8,
              backgroundColor: cs.surfaceContainerHigh,
              valueColor: AlwaysStoppedAnimation<Color>(AppColors.cuackYellow),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            l.pdLevelProgress(cuacks, cuacksTarget, percent),
            style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
          ),
          const SizedBox(height: 4),
          Text(
            l.pdLevelRemaining(remaining, levelLabel),
            style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}
