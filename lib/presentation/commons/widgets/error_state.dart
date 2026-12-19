import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_tokens.dart';
import '../../../core/errors/app_error.dart';
import '../../../core/theme/app_colors.dart';
import '../../../domain/session_required_exception.dart';
import '../../../l10n/app_localizations.dart';

/// Mensaje "adecuado" para un error de carga: distingue sesión expirada,
/// problemas de red y el resto de fallos para no culpabilizar siempre a la
/// conexión.
String errorMessageFor(AppLocalizations l10n, Object? error) {
  if (error is SessionRequiredException) return l10n.loginRequired;
  if (error == null) return l10n.errorLoadingContent;
  switch (classifyAppError(error)) {
    case AppErrorKind.network:
      return l10n.errNetwork;
    case AppErrorKind.unauthorized:
      return l10n.loginRequired;
    case AppErrorKind.notFound:
      return l10n.errNotFound;
    case AppErrorKind.validation:
      return l10n.errValidation;
    default:
      return l10n.errorLoadingContent;
  }
}

/// Estado de error con botón de reintento. Patrón único para las vistas que
/// fallan al cargar su contenido.
class ErrorState extends StatelessWidget {
  final VoidCallback onRetry;
  final String? message;

  const ErrorState({super.key, required this.onRetry, this.message});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.cloud_off, color: AppColors.textMuted, size: 48),
            const SizedBox(height: 12),
            Text(
              message ?? l10n.errorLoadingContent,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: onRetry,
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.primaryContainer,
                foregroundColor: AppColors.textPrimary,
              ),
              icon: const Icon(Icons.refresh),
              label: Text(l10n.retry),
            ),
          ],
        ),
      ),
    );
  }
}
