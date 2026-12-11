import 'package:country_code_picker/country_code_picker.dart';
// country_code_picker 3.4.1 still uses Flutter's old Material inherited types.
// Keep this compatibility bridge local until the dependency adopts material_ui.
// ignore: deprecated_member_use
import 'package:flutter/material.dart' as legacy;
import 'package:flutter_localizations/flutter_localizations.dart'
    as legacy_l10n;
import 'package:material_ui/material_ui.dart';

/// Adapts only the vendor picker; its dialog captures this InheritedTheme too.
class WBCountryPickerScope extends StatelessWidget {
  const WBCountryPickerScope({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final oldColors =
        legacy.ColorScheme.fromSeed(
          seedColor: colors.primary,
          brightness: colors.brightness,
        ).copyWith(
          primary: colors.primary,
          onPrimary: colors.onPrimary,
          secondary: colors.secondary,
          onSecondary: colors.onSecondary,
          surface: colors.surface,
          onSurface: colors.onSurface,
          surfaceContainerHigh: colors.surfaceContainerHigh,
          onSurfaceVariant: colors.onSurfaceVariant,
          outline: colors.outline,
          error: colors.error,
          onError: colors.onError,
        );
    final oldTheme = legacy.ThemeData(
      colorScheme: oldColors,
      useMaterial3: theme.useMaterial3,
      scaffoldBackgroundColor: theme.scaffoldBackgroundColor,
      textTheme: legacy.TextTheme(
        bodyMedium: theme.textTheme.bodyMedium,
        bodyLarge: theme.textTheme.bodyLarge,
        bodySmall: theme.textTheme.bodySmall,
        labelLarge: theme.textTheme.labelLarge,
        titleLarge: theme.textTheme.titleLarge,
      ),
    );
    return _PickerInheritedTheme(
      theme: oldTheme,
      locale: Localizations.localeOf(context),
      child: _PickerScope(
        theme: oldTheme,
        locale: Localizations.localeOf(context),
        child: child,
      ),
    );
  }
}

class _PickerInheritedTheme extends InheritedTheme {
  const _PickerInheritedTheme({
    required this.theme,
    required this.locale,
    required super.child,
  });
  final legacy.ThemeData theme;
  final Locale locale;

  @override
  Widget wrap(BuildContext context, Widget child) =>
      _PickerScope(theme: theme, locale: locale, child: child);

  @override
  bool updateShouldNotify(_PickerInheritedTheme oldWidget) =>
      theme != oldWidget.theme || locale != oldWidget.locale;
}

class _PickerScope extends StatelessWidget {
  const _PickerScope({
    required this.theme,
    required this.locale,
    required this.child,
  });
  final legacy.ThemeData theme;
  final Locale locale;
  final Widget child;

  @override
  Widget build(BuildContext context) => Localizations.override(
    context: context,
    locale: locale,
    delegates: const [
      // The vendor resolves these old types, not material_ui's delegates.
      // ignore: deprecated_member_use
      legacy_l10n.GlobalMaterialLocalizations.delegate,
      // ignore: deprecated_member_use
      legacy_l10n.GlobalCupertinoLocalizations.delegate,
      CountryLocalizations.delegate,
    ],
    // Phone codes and the search value keep their leading plus in Arabic.
    // This international numeric selector remains LTR; country names still
    // use the host locale. Main field labels/errors live outside this scope.
    child: Directionality(
      textDirection: TextDirection.ltr,
      child: legacy.Theme(data: theme, child: child),
    ),
  );
}
