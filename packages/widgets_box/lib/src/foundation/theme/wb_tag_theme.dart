import 'package:material_ui/material_ui.dart';

import 'wb_component_theme.dart';

/// Sparse presentation defaults for WBTag. Null fields inherit.
@immutable
class WBTagTheme extends WBComponentTheme<WBTagTheme> {
  final TextStyle? style;
  final Color? backgroundColor;
  final Color? textColor;
  final EdgeInsetsGeometry? padding;
  final double? radius;
  const WBTagTheme({
    this.style,
    this.backgroundColor,
    this.textColor,
    this.padding,
    this.radius,
  });
  @override
  WBTagTheme merge(WBTagTheme? other) => other == null
      ? this
      : WBTagTheme(
          style: style?.merge(other.style) ?? other.style,
          backgroundColor: other.backgroundColor ?? backgroundColor,
          textColor: other.textColor ?? textColor,
          padding: other.padding ?? padding,
          radius: other.radius ?? radius,
        );
  @override
  WBTagTheme copyWith({
    TextStyle? style,
    Color? backgroundColor,
    Color? textColor,
    EdgeInsetsGeometry? padding,
    double? radius,
  }) => WBTagTheme(
    style: style ?? this.style,
    backgroundColor: backgroundColor ?? this.backgroundColor,
    textColor: textColor ?? this.textColor,
    padding: padding ?? this.padding,
    radius: radius ?? this.radius,
  );
  @override
  List<Object?> get values => [
    style,
    backgroundColor,
    textColor,
    padding,
    radius,
  ];
}
