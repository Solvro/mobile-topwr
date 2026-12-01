import "package:material_ui/material_ui.dart";

import "../l10n/app_localizations.dart";

/// Use instead of `AppLocalizations.localizationsDelegates`.
///
/// The `gen-l10n` output still adds the Material/Cupertino delegates from
/// `flutter_localizations`. Those provide the legacy `MaterialLocalizations` type
/// from `package:flutter/material.dart`, which widgets from `package:material_ui`
/// can't find. `GlobalMaterialLocalizations.delegates` from `material_ui` provides
/// the Widgets, Material and Cupertino (`cupertino_ui`) localizations.
const appLocalizationsDelegates = <LocalizationsDelegate<dynamic>>[
  AppLocalizations.delegate,
  ...GlobalMaterialLocalizations.delegates,
];
