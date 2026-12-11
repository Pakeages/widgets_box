import 'package:material_ui/material_ui.dart';

import 'wb_theme_data.dart';
export 'wb_component_theme.dart';
export 'wb_button_theme.dart';
export 'wb_card_theme.dart';
export 'wb_input_theme.dart';
export 'wb_toast_theme.dart';
export 'wb_theme_data.dart';
export 'wb_tokens.dart';

/// A sparse configuration scope. Omitted values inherit field-by-field.
class WBTheme extends StatelessWidget {
  final WBThemeData data;
  final Widget child;
  const WBTheme({super.key, required this.data, required this.child});

  static WBThemeData of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<_WBThemeScope>();
    final base = Theme.of(context).extension<WBThemeData>();
    if (scope == null) return base ?? WBThemeData.defaults;
    // Common path reuses the resolved immutable configuration. A scope above
    // MaterialApp (or a nested Flutter Theme) still sees the current extension.
    return identical(base, scope.base)
        ? scope.data
        : (base ?? WBThemeData.defaults).merge(scope.overrides);
  }

  @override
  Widget build(BuildContext context) {
    final parent = context.dependOnInheritedWidgetOfExactType<_WBThemeScope>();
    final overrides = (parent?.overrides ?? WBThemeData.defaults).merge(data);
    final base = Theme.of(context).extension<WBThemeData>();
    return _WBThemeScope(
      base: base,
      overrides: overrides,
      data: (base ?? WBThemeData.defaults).merge(overrides),
      child: child,
    );
  }
}

/// InheritedTheme capture preserves the invocation scope on Navigator routes.
class _WBThemeScope extends InheritedTheme {
  final WBThemeData? base;
  final WBThemeData overrides;
  final WBThemeData data;
  const _WBThemeScope({
    required this.base,
    required this.overrides,
    required this.data,
    required super.child,
  });
  @override
  bool updateShouldNotify(_WBThemeScope oldWidget) =>
      data != oldWidget.data || overrides != oldWidget.overrides;
  @override
  Widget wrap(BuildContext context, Widget child) =>
      _WBThemeScope(base: base, overrides: overrides, data: data, child: child);
}
