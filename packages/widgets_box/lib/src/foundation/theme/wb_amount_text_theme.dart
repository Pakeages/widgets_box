import 'package:material_ui/material_ui.dart';

import 'wb_component_theme.dart';

/// Sparse presentation defaults for [WBAmountText]. Null fields inherit.
@immutable
class WBAmountTextTheme extends WBComponentTheme<WBAmountTextTheme> {
  final TextStyle? style;
  final TextStyle? currencyStyle;
  final TextStyle? oldPriceStyle;
  final Color? color;
  final double? spacing;
  const WBAmountTextTheme({
    this.style,
    this.currencyStyle,
    this.oldPriceStyle,
    this.color,
    this.spacing,
  });
  @override
  WBAmountTextTheme merge(WBAmountTextTheme? other) => other == null
      ? this
      : WBAmountTextTheme(
          style: style?.merge(other.style) ?? other.style,
          currencyStyle:
              currencyStyle?.merge(other.currencyStyle) ?? other.currencyStyle,
          oldPriceStyle:
              oldPriceStyle?.merge(other.oldPriceStyle) ?? other.oldPriceStyle,
          color: other.color ?? color,
          spacing: other.spacing ?? spacing,
        );
  @override
  WBAmountTextTheme copyWith({
    TextStyle? style,
    TextStyle? currencyStyle,
    TextStyle? oldPriceStyle,
    Color? color,
    double? spacing,
  }) => merge(
    WBAmountTextTheme(
      style: style,
      currencyStyle: currencyStyle,
      oldPriceStyle: oldPriceStyle,
      color: color,
      spacing: spacing,
    ),
  );
  @override
  List<Object?> get values => [
    style,
    currencyStyle,
    oldPriceStyle,
    color,
    spacing,
  ];
}
