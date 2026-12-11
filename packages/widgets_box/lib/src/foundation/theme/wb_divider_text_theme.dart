import 'package:material_ui/material_ui.dart';

import 'wb_component_theme.dart';

/// Sparse presentation defaults for [WBDividerText]. Null fields inherit.
@immutable
class WBDividerTextTheme extends WBComponentTheme<WBDividerTextTheme> {
  final TextStyle? textStyle;
  final Color? lineColor;
  final double? thickness;
  final double? spacing;
  final EdgeInsetsGeometry? padding;
  const WBDividerTextTheme({
    this.textStyle,
    this.lineColor,
    this.thickness,
    this.spacing,
    this.padding,
  });
  @override
  WBDividerTextTheme merge(WBDividerTextTheme? other) => other == null
      ? this
      : WBDividerTextTheme(
          textStyle: textStyle?.merge(other.textStyle) ?? other.textStyle,
          lineColor: other.lineColor ?? lineColor,
          thickness: other.thickness ?? thickness,
          spacing: other.spacing ?? spacing,
          padding: other.padding ?? padding,
        );
  @override
  WBDividerTextTheme copyWith({
    TextStyle? textStyle,
    Color? lineColor,
    double? thickness,
    double? spacing,
    EdgeInsetsGeometry? padding,
  }) => merge(
    WBDividerTextTheme(
      textStyle: textStyle,
      lineColor: lineColor,
      thickness: thickness,
      spacing: spacing,
      padding: padding,
    ),
  );
  @override
  List<Object?> get values => [
    textStyle,
    lineColor,
    thickness,
    spacing,
    padding,
  ];
}
