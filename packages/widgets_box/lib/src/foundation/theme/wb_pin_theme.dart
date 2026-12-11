import 'package:material_ui/material_ui.dart';

import 'wb_component_theme.dart';

/// Sparse presentation defaults for Pin.
class WBPinTheme extends WBComponentTheme<WBPinTheme> {
  const WBPinTheme({
    this.cellSize,
    this.spacing,
    this.radius,
    this.borderWidth,
    this.activeColor,
    this.borderColor,
    this.fillColor,
    this.textStyle,
    this.disabledFillColor,
    this.disabledBorderColor,
  });
  final double? cellSize;
  final double? spacing;
  final double? radius;
  final double? borderWidth;
  final Color? activeColor;
  final Color? borderColor;
  final Color? fillColor;
  final TextStyle? textStyle;
  final Color? disabledFillColor;
  final Color? disabledBorderColor;
  @override
  WBPinTheme merge(WBPinTheme? other) => WBPinTheme(
    cellSize: other?.cellSize ?? cellSize,
    spacing: other?.spacing ?? spacing,
    radius: other?.radius ?? radius,
    borderWidth: other?.borderWidth ?? borderWidth,
    activeColor: other?.activeColor ?? activeColor,
    borderColor: other?.borderColor ?? borderColor,
    fillColor: other?.fillColor ?? fillColor,
    textStyle: textStyle?.merge(other?.textStyle) ?? other?.textStyle,
    disabledFillColor: other?.disabledFillColor ?? disabledFillColor,
    disabledBorderColor: other?.disabledBorderColor ?? disabledBorderColor,
  );
  @override
  List<Object?> get values => [
    cellSize,
    spacing,
    radius,
    borderWidth,
    activeColor,
    borderColor,
    fillColor,
    textStyle,
    disabledFillColor,
    disabledBorderColor,
  ];
}
