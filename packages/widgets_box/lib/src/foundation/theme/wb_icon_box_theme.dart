import 'package:material_ui/material_ui.dart';

import 'wb_component_theme.dart';

/// Sparse presentation defaults for WBIconBox. Null fields inherit.
@immutable
class WBIconBoxTheme extends WBComponentTheme<WBIconBoxTheme> {
  final double? size;
  final double? iconSize;
  final Color? color;
  final Color? backgroundColor;
  final double? radius;
  final EdgeInsetsGeometry? padding;
  final double? fillOpacity;
  const WBIconBoxTheme({
    this.size,
    this.iconSize,
    this.color,
    this.backgroundColor,
    this.radius,
    this.padding,
    this.fillOpacity,
  });
  @override
  WBIconBoxTheme merge(WBIconBoxTheme? other) => other == null
      ? this
      : WBIconBoxTheme(
          size: other.size ?? size,
          iconSize: other.iconSize ?? iconSize,
          color: other.color ?? color,
          backgroundColor: other.backgroundColor ?? backgroundColor,
          radius: other.radius ?? radius,
          padding: other.padding ?? padding,
          fillOpacity: other.fillOpacity ?? fillOpacity,
        );
  @override
  WBIconBoxTheme copyWith({
    double? size,
    double? iconSize,
    Color? color,
    Color? backgroundColor,
    double? radius,
    EdgeInsetsGeometry? padding,
    double? fillOpacity,
  }) => WBIconBoxTheme(
    size: size ?? this.size,
    iconSize: iconSize ?? this.iconSize,
    color: color ?? this.color,
    backgroundColor: backgroundColor ?? this.backgroundColor,
    radius: radius ?? this.radius,
    padding: padding ?? this.padding,
    fillOpacity: fillOpacity ?? this.fillOpacity,
  );
  @override
  List<Object?> get values => [
    size,
    iconSize,
    color,
    backgroundColor,
    radius,
    padding,
    fillOpacity,
  ];
}
