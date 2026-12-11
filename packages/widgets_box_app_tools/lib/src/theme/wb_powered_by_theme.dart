import 'package:material_ui/material_ui.dart';
import 'package:widgets_box/widgets_box.dart';

/// Sparse presentation defaults. Null fields inherit from the enclosing scope.
@immutable
class WBPoweredByTheme extends WBComponentTheme<WBPoweredByTheme> {
  const WBPoweredByTheme({
    this.style,
    this.spacing,
    this.runSpacing,
    this.alignment,
    this.padding,
    this.borderRadius,
    this.splashColor,
    this.focusColor,
    this.hoverColor,
  });
  final TextStyle? style;
  final double? spacing;
  final double? runSpacing;
  final WrapAlignment? alignment;
  final EdgeInsetsGeometry? padding;
  final BorderRadius? borderRadius;
  final Color? splashColor;
  final Color? focusColor;
  final Color? hoverColor;

  @override
  WBPoweredByTheme merge(WBPoweredByTheme? other) => other == null
      ? this
      : WBPoweredByTheme(
          style: style?.merge(other.style) ?? other.style,
          spacing: other.spacing ?? spacing,
          runSpacing: other.runSpacing ?? runSpacing,
          alignment: other.alignment ?? alignment,
          padding: other.padding ?? padding,
          borderRadius: other.borderRadius ?? borderRadius,
          splashColor: other.splashColor ?? splashColor,
          focusColor: other.focusColor ?? focusColor,
          hoverColor: other.hoverColor ?? hoverColor,
        );

  @override
  List<Object?> get values => [
    style,
    spacing,
    runSpacing,
    alignment,
    padding,
    borderRadius,
    splashColor,
    focusColor,
    hoverColor,
  ];
}
