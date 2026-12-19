import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import '../../../../core/theme/app_tokens.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../commons/widgets/snackbars.dart';

/// Card blanca con un dato de transferencia (IBAN o concepto) y, opcionalmente,
/// un botón para copiarlo. Compartida entre el checkout y la confirmación para
/// mantener el mismo estilo, cambiando solo el contenido y la acción.
class TransferInfoCard extends StatelessWidget {
  /// Etiqueta superior del dato (p.ej. 'IBAN de Cuackdra Laguna S.L.').
  final String label;

  /// Valor mostrado. Si [copyValue] no es null también es lo que se copia.
  final String text;

  /// Estilo del valor (por defecto texto en negrita).
  final TextStyle? textStyle;

  /// Línea secundaria opcional bajo el valor (p.ej. el banco del IBAN).
  final String? caption;

  /// Si se proporciona, muestra el botón de copiar con este texto como valor.
  final String? copyValue;

  /// Tooltip del botón de copiar.
  final String? copyTooltip;

  /// Mensaje de snackbar al copiar.
  final String? copySnack;

  /// Badge opcional que sustituye al botón de copiar (p.ej. 'Imprescindible').
  final String? badge;

  const TransferInfoCard({
    super.key,
    required this.label,
    required this.text,
    this.textStyle,
    this.caption,
    this.copyValue,
    this.copyTooltip,
    this.copySnack,
    this.badge,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final trailing = _trailing(context, l10n);

    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        border: Border.all(
          color: AppColors.outlineVariant.withValues(alpha: 0.5),
        ),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: AppColors.outline,
                    fontSize: 12,
                    letterSpacing: 0.6,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  text,
                  style:
                      textStyle ??
                      theme.textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                ),
                if (caption != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    caption!,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: AppColors.secondary,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ],
            ),
          ),
          if (trailing != null) ...[const SizedBox(width: 8), trailing],
        ],
      ),
    );
  }

  Widget? _trailing(BuildContext context, AppLocalizations l10n) {
    if (copyValue != null) {
      return IconButton(
        onPressed: () async {
          await Clipboard.setData(ClipboardData(text: copyValue!));
          if (context.mounted) {
            showSnack(context, copySnack ?? l10n.coIbanCopied);
          }
        },
        icon: const Icon(Icons.content_copy, size: 18),
        tooltip: copyTooltip,
        color: AppColors.onSurface,
        style: IconButton.styleFrom(
          backgroundColor: AppColors.surfaceContainerLow,
        ),
      );
    }
    if (badge != null) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: 3),
        decoration: BoxDecoration(
          color: AppColors.primaryContainer,
          borderRadius: BorderRadius.circular(AppRadius.pill),
        ),
        child: Text(
          badge!,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
            color: AppColors.onPrimaryContainer,
            fontWeight: FontWeight.w800,
          ),
        ),
      );
    }
    return null;
  }
}
