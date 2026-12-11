import 'package:material_ui/material_ui.dart';

import 'wb_component_theme.dart';

/// Sparse presentation defaults for [WBStatusBadge]. Null fields inherit.
@immutable
class WBStatusBadgeTheme extends WBComponentTheme<WBStatusBadgeTheme> {
  final Color? color;
  final bool? outlined;
  final bool? showBorder;
  final bool? leadingDot;
  final double? height;
  final double? radius;
  final BorderRadiusGeometry? borderRadius;
  final TextStyle? style;
  final EdgeInsetsGeometry? padding;
  final double? fillOpacity;
  const WBStatusBadgeTheme({
    this.color,
    this.outlined,
    this.showBorder,
    this.leadingDot,
    this.height,
    this.radius,
    this.borderRadius,
    this.style,
    this.padding,
    this.fillOpacity,
  });
  @override
  WBStatusBadgeTheme merge(WBStatusBadgeTheme? other) => other == null
      ? this
      : WBStatusBadgeTheme(
          color: other.color ?? color,
          outlined: other.outlined ?? outlined,
          showBorder: other.showBorder ?? showBorder,
          leadingDot: other.leadingDot ?? leadingDot,
          height: other.height ?? height,
          radius: other.radius ?? radius,
          borderRadius: other.borderRadius ?? borderRadius,
          style: style?.merge(other.style) ?? other.style,
          padding: other.padding ?? padding,
          fillOpacity: other.fillOpacity ?? fillOpacity,
        );
  @override
  WBStatusBadgeTheme copyWith({
    Color? color,
    bool? outlined,
    bool? showBorder,
    bool? leadingDot,
    double? height,
    double? radius,
    BorderRadiusGeometry? borderRadius,
    TextStyle? style,
    EdgeInsetsGeometry? padding,
    double? fillOpacity,
  }) => merge(
    WBStatusBadgeTheme(
      color: color,
      outlined: outlined,
      showBorder: showBorder,
      leadingDot: leadingDot,
      height: height,
      radius: radius,
      borderRadius: borderRadius,
      style: style,
      padding: padding,
      fillOpacity: fillOpacity,
    ),
  );
  @override
  List<Object?> get values => [
    color,
    outlined,
    showBorder,
    leadingDot,
    height,
    radius,
    borderRadius,
    style,
    padding,
    fillOpacity,
  ];
}
