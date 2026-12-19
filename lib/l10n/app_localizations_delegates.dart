import 'package:cupertino_ui/cupertino_ui.dart' show GlobalCupertinoLocalizations;
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:flutter/widgets.dart';

import 'app_localizations.dart';

/// Delegados de localización compatibles con `material_ui`/`cupertino_ui`.
///
/// No usar `AppLocalizations.localizationsDelegates` directamente: el archivo
/// generado por `gen-l10n` importa los delegados de Flutter y rompe la
/// resolución de `MaterialLocalizations` cuando la app usa `material_ui`.
const List<LocalizationsDelegate<dynamic>> appLocalizationsDelegates =
    <LocalizationsDelegate<dynamic>>[
  AppLocalizations.delegate,
  GlobalMaterialLocalizations.delegate,
  GlobalWidgetsLocalizations.delegate,
  GlobalCupertinoLocalizations.delegate,
];
