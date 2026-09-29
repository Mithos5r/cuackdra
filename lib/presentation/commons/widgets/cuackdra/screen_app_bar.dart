import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

/// AppBar estándar de Cuackdra: título + subtítulo alineado a la izquierda,
/// leading de retroceso y actions opcionales. Unifica el estilo visual en todas
/// las pantallas secundarias.
class CuackdraAppBar extends StatelessWidget implements PreferredSizeWidget {
  /// Título principal (texto plano).
  final String? title;

  /// Widget alternativo para el título (p.ej. Row con chip + texto dinámico).
  final Widget? titleWidget;

  /// Subtítulo opcional debajo del título.
  final String? subtitle;

  /// Color del subtítulo. Por defecto `AppColors.textMuted`.
  final Color? subtitleColor;

  /// Botones de acción a la derecha (iconos, badges, etc.).
  final List<Widget> actions;

  const CuackdraAppBar({
    super.key,
    this.title,
    this.titleWidget,
    this.subtitle,
    this.subtitleColor,
    this.actions = const [],
  }) : assert(
         title != null || titleWidget != null,
         'Proporciona title o titleWidget',
       );

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final tt = Theme.of(context).textTheme;
    final effectiveTitle = titleWidget ?? Text(title!);

    return AppBar(
      backgroundColor: AppColors.background,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios_new),
        onPressed: () => Navigator.of(context).maybePop(),
      ),
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          effectiveTitle,
          if (subtitle != null)
            Text(
              subtitle!,
              style: tt.labelMedium?.copyWith(
                color: subtitleColor ?? AppColors.textMuted,
              ),
            ),
        ],
      ),
      actions: actions.isEmpty ? null : actions,
    );
  }
}
