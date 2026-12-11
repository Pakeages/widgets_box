import 'package:material_ui/material_ui.dart';

import 'wb_component_theme.dart';

/// Sparse presentation defaults for WBWelcome. Null fields inherit.
@immutable
class WBWelcomeTheme extends WBComponentTheme<WBWelcomeTheme> {
  final TextStyle? greetingStyle;
  final TextStyle? dateStyle;
  final double? spacing;
  const WBWelcomeTheme({this.greetingStyle, this.dateStyle, this.spacing});
  @override
  WBWelcomeTheme merge(WBWelcomeTheme? other) => other == null
      ? this
      : WBWelcomeTheme(
          greetingStyle:
              greetingStyle?.merge(other.greetingStyle) ?? other.greetingStyle,
          dateStyle: dateStyle?.merge(other.dateStyle) ?? other.dateStyle,
          spacing: other.spacing ?? spacing,
        );
  @override
  WBWelcomeTheme copyWith({
    TextStyle? greetingStyle,
    TextStyle? dateStyle,
    double? spacing,
  }) => WBWelcomeTheme(
    greetingStyle: greetingStyle ?? this.greetingStyle,
    dateStyle: dateStyle ?? this.dateStyle,
    spacing: spacing ?? this.spacing,
  );
  @override
  List<Object?> get values => [greetingStyle, dateStyle, spacing];
}
