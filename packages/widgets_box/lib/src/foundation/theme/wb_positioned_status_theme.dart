import 'package:material_ui/material_ui.dart';

import 'wb_component_theme.dart';

/// Sparse presentation defaults for WBPositionedStatus. Null fields inherit.
@immutable
class WBPositionedStatusTheme
    extends WBComponentTheme<WBPositionedStatusTheme> {
  final double? height;
  final BorderRadiusGeometry? borderRadius;
  final Color? backgroundColor;
  final Color? textColor;
  final TextStyle? style;
  final EdgeInsetsGeometry? padding;
  final double? end;
  final double? top;
  final Clip? clipBehavior;
  const WBPositionedStatusTheme({
    this.height,
    this.borderRadius,
    this.backgroundColor,
    this.textColor,
    this.style,
    this.padding,
    this.end,
    this.top,
    this.clipBehavior,
  });
  @override
  WBPositionedStatusTheme merge(WBPositionedStatusTheme? other) => other == null
      ? this
      : WBPositionedStatusTheme(
          height: other.height ?? height,
          borderRadius: other.borderRadius ?? borderRadius,
          backgroundColor: other.backgroundColor ?? backgroundColor,
          textColor: other.textColor ?? textColor,
          style: style?.merge(other.style) ?? other.style,
          padding: other.padding ?? padding,
          end: other.end ?? end,
          top: other.top ?? top,
          clipBehavior: other.clipBehavior ?? clipBehavior,
        );
  @override
  WBPositionedStatusTheme copyWith({
    double? height,
    BorderRadiusGeometry? borderRadius,
    Color? backgroundColor,
    Color? textColor,
    TextStyle? style,
    EdgeInsetsGeometry? padding,
    double? end,
    double? top,
    Clip? clipBehavior,
  }) => WBPositionedStatusTheme(
    height: height ?? this.height,
    borderRadius: borderRadius ?? this.borderRadius,
    backgroundColor: backgroundColor ?? this.backgroundColor,
    textColor: textColor ?? this.textColor,
    style: style ?? this.style,
    padding: padding ?? this.padding,
    end: end ?? this.end,
    top: top ?? this.top,
    clipBehavior: clipBehavior ?? this.clipBehavior,
  );
  @override
  List<Object?> get values => [
    height,
    borderRadius,
    backgroundColor,
    textColor,
    style,
    padding,
    end,
    top,
    clipBehavior,
  ];
}
