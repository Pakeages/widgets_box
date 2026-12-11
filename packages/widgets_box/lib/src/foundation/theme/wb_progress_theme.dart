import 'package:material_ui/material_ui.dart';

import 'wb_component_theme.dart';

@immutable
class WBProgressTheme extends WBComponentTheme<WBProgressTheme> {
  final Color? color;
  final Color? backgroundColor;
  final double? strokeWidth;
  final double? size;
  final EdgeInsetsGeometry? padding;
  const WBProgressTheme({
    this.color,
    this.backgroundColor,
    this.strokeWidth,
    this.size,
    this.padding,
  });
  @override
  WBProgressTheme merge(WBProgressTheme? other) => other == null
      ? this
      : WBProgressTheme(
          color: other.color ?? color,
          backgroundColor: other.backgroundColor ?? backgroundColor,
          strokeWidth: other.strokeWidth ?? strokeWidth,
          size: other.size ?? size,
          padding: other.padding ?? padding,
        );
  @override
  WBProgressTheme copyWith({
    Color? color,
    Color? backgroundColor,
    double? strokeWidth,
    double? size,
    EdgeInsetsGeometry? padding,
  }) => merge(
    WBProgressTheme(
      color: color,
      backgroundColor: backgroundColor,
      strokeWidth: strokeWidth,
      size: size,
      padding: padding,
    ),
  );
  @override
  List<Object?> get values => [
    color,
    backgroundColor,
    strokeWidth,
    size,
    padding,
  ];
}
