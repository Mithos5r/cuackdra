import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';

/// Muestra un SnackBar de "Próximamente".
void showComingSoon(BuildContext context) {
  showSnack(context, AppLocalizations.of(context).comingSoon);
}

/// Muestra un SnackBar simple, sustituyendo el anterior si hay uno activo.
void showSnack(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
    ..clearSnackBars()
    ..showSnackBar(SnackBar(content: Text(message)));
}
