import 'package:material_ui/material_ui.dart';

extension WBTextExtension on BuildContext {
  TextStyle? get bodySmall => Theme.of(this).textTheme.bodySmall;

  TextStyle? get bodyMedium => Theme.of(this).textTheme.bodyMedium;

  TextStyle? get bodyLarge => Theme.of(this).textTheme.bodyLarge;

  TextStyle? get labelSmall => Theme.of(this).textTheme.labelSmall;

  TextStyle? get labelMedium => Theme.of(this).textTheme.labelMedium;

  TextStyle? get labelLarge => Theme.of(this).textTheme.labelLarge;

  TextStyle? get titleSmall => Theme.of(this).textTheme.titleSmall;

  TextStyle? get titleMedium => Theme.of(this).textTheme.titleMedium;

  TextStyle? get titleLarge => Theme.of(this).textTheme.titleLarge;

  TextStyle? get displaySmall => Theme.of(this).textTheme.displaySmall;

  TextStyle? get displayMedium => Theme.of(this).textTheme.displayMedium;

  TextStyle? get displayLarge => Theme.of(this).textTheme.displayLarge;

  TextStyle? get headlineSmall => Theme.of(this).textTheme.headlineSmall;

  TextStyle? get headlineMedium => Theme.of(this).textTheme.headlineMedium;

  TextStyle? get headlineLarge => Theme.of(this).textTheme.headlineLarge;
}

extension WBDarkThemeExtension on BuildContext {
  bool get isDark => Theme.of(this).brightness == Brightness.dark;
}

extension WBCaseExtension on String {
  String get toCapitalLetter =>
      isEmpty ? this : "${this[0].toUpperCase()}${substring(1).toLowerCase()}";
}

extension WBViewportExtension on BuildContext {
  bool get isLandscape =>
      MediaQuery.of(this).orientation == Orientation.landscape;

  bool get isPortrait =>
      MediaQuery.of(this).orientation == Orientation.portrait;

  /// True on tablet-class devices (shortest side ≥ 600dp), the common
  /// breakpoint every app hand-rolls for phone/tablet layout switching.
  bool get isTablet => MediaQuery.of(this).size.shortestSide >= 600;
}

/// Locale helpers. [isArabic] mirrors the check every app re-implements; it
/// reads the active [Localizations] locale, so it follows the in-app switcher.
extension WBLocaleExtension on BuildContext {
  bool get isArabic => Localizations.localeOf(this).languageCode == 'ar';

  bool get isEnglish => Localizations.localeOf(this).languageCode == 'en';
}

/// `MediaQuery` shortcuts for the values apps read most often.
extension WBMediaQueryExtension on BuildContext {
  double get width => MediaQuery.sizeOf(this).width;

  double get height => MediaQuery.sizeOf(this).height;

  /// Safe-area inset at the top (status bar / notch).
  double get topPadding => MediaQuery.viewPaddingOf(this).top;

  /// Safe-area inset at the bottom (home indicator / nav bar).
  double get bottomPadding => MediaQuery.viewPaddingOf(this).bottom;

  /// Height currently obscured by the on-screen keyboard.
  double get keyboardInset => MediaQuery.viewInsetsOf(this).bottom;
}
