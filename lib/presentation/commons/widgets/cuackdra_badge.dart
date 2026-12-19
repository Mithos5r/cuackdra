import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_tokens.dart';
import '../../../../core/theme/app_colors.dart';

enum BadgeStyle { mint, peach, cuack, pink, dark }

class CuackdraBadge extends StatelessWidget {
  final String label;
  final BadgeStyle style;
  final IconData? icon;

  const CuackdraBadge({
    super.key,
    required this.label,
    this.style = BadgeStyle.mint,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final (bg, fg) = switch (style) {
      BadgeStyle.mint => (AppColors.mintContainer, AppColors.mintText),
      BadgeStyle.peach => (AppColors.peachContainer, AppColors.peachText),
      BadgeStyle.cuack => (AppColors.cuackYellow, AppColors.cuackYellowText),
      BadgeStyle.pink => (AppColors.babyPink, AppColors.tertiary),
      BadgeStyle.dark => (AppColors.textPrimary, Colors.white),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(AppRadius.pill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 12, color: fg),
            const SizedBox(width: 3),
          ],
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: fg,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.3,
            ),
          ),
        ],
      ),
    );
  }
}
