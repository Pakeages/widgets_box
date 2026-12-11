import 'package:material_ui/material_ui.dart';

import 'wb_component_theme.dart';

/// Sparse presentation defaults for WBStatus. Null fields inherit.
@immutable
class WBStatusTheme extends WBComponentTheme<WBStatusTheme> {
  final double? height;
  final BorderRadiusGeometry? borderRadius;
  final Color? backgroundColor;
  final Color? textColor;
  final double? radius;
  final TextStyle? style;
  final EdgeInsetsGeometry? padding;
  final bool? outlined;
  final Color? borderColor;
  final bool? leadingDot;
  final double? iconSize;
  final double? iconSpacing;
  final double? dotSize;
  final double? dotSpacing;
  final double? borderWidth;
  final double? fillOpacity;
  const WBStatusTheme({
    this.height,
    this.borderRadius,
    this.backgroundColor,
    this.textColor,
    this.radius,
    this.style,
    this.padding,
    this.outlined,
    this.borderColor,
    this.leadingDot,
    this.iconSize,
    this.iconSpacing,
    this.dotSize,
    this.dotSpacing,
    this.borderWidth,
    this.fillOpacity,
  });
  @override
  WBStatusTheme merge(WBStatusTheme? other) => other == null
      ? this
      : WBStatusTheme(
          height: other.height ?? height,
          borderRadius: other.borderRadius ?? borderRadius,
          backgroundColor: other.backgroundColor ?? backgroundColor,
          textColor: other.textColor ?? textColor,
          radius: other.radius ?? radius,
          style: style?.merge(other.style) ?? other.style,
          padding: other.padding ?? padding,
          outlined: other.outlined ?? outlined,
          borderColor: other.borderColor ?? borderColor,
          leadingDot: other.leadingDot ?? leadingDot,
          iconSize: other.iconSize ?? iconSize,
          iconSpacing: other.iconSpacing ?? iconSpacing,
          dotSize: other.dotSize ?? dotSize,
          dotSpacing: other.dotSpacing ?? dotSpacing,
          borderWidth: other.borderWidth ?? borderWidth,
          fillOpacity: other.fillOpacity ?? fillOpacity,
        );
  @override
  WBStatusTheme copyWith({
    double? height,
    BorderRadiusGeometry? borderRadius,
    Color? backgroundColor,
    Color? textColor,
    double? radius,
    TextStyle? style,
    EdgeInsetsGeometry? padding,
    bool? outlined,
    Color? borderColor,
    bool? leadingDot,
    double? iconSize,
    double? iconSpacing,
    double? dotSize,
    double? dotSpacing,
    double? borderWidth,
    double? fillOpacity,
  }) => WBStatusTheme(
    height: height ?? this.height,
    borderRadius: borderRadius ?? this.borderRadius,
    backgroundColor: backgroundColor ?? this.backgroundColor,
    textColor: textColor ?? this.textColor,
    radius: radius ?? this.radius,
    style: style ?? this.style,
    padding: padding ?? this.padding,
    outlined: outlined ?? this.outlined,
    borderColor: borderColor ?? this.borderColor,
    leadingDot: leadingDot ?? this.leadingDot,
    iconSize: iconSize ?? this.iconSize,
    iconSpacing: iconSpacing ?? this.iconSpacing,
    dotSize: dotSize ?? this.dotSize,
    dotSpacing: dotSpacing ?? this.dotSpacing,
    borderWidth: borderWidth ?? this.borderWidth,
    fillOpacity: fillOpacity ?? this.fillOpacity,
  );
  @override
  List<Object?> get values => [
    height,
    borderRadius,
    backgroundColor,
    textColor,
    radius,
    style,
    padding,
    outlined,
    borderColor,
    leadingDot,
    iconSize,
    iconSpacing,
    dotSize,
    dotSpacing,
    borderWidth,
    fillOpacity,
  ];
}
