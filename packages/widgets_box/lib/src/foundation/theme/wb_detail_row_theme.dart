import 'package:material_ui/material_ui.dart';

import 'wb_component_theme.dart';
import '../../components/content/wb_detail_row.dart' show WBDetailAxis;

/// Sparse presentation defaults for WBDetailRow. Null fields inherit.
@immutable
class WBDetailRowTheme extends WBComponentTheme<WBDetailRowTheme> {
  final Color? valueColor;
  final bool? emphasized;
  final WBDetailAxis? axis;
  final EdgeInsetsGeometry? padding;
  final TextStyle? labelStyle;
  final TextStyle? valueStyle;
  final int? labelFlex;
  final int? valueFlex;
  final double? iconSize;
  final Color? iconColor;
  final double? iconSpacing;
  final double? valueIconSpacing;
  final double? spacing;
  final double? verticalSpacing;
  const WBDetailRowTheme({
    this.valueColor,
    this.emphasized,
    this.axis,
    this.padding,
    this.labelStyle,
    this.valueStyle,
    this.labelFlex,
    this.valueFlex,
    this.iconSize,
    this.iconColor,
    this.iconSpacing,
    this.valueIconSpacing,
    this.spacing,
    this.verticalSpacing,
  });
  @override
  WBDetailRowTheme merge(WBDetailRowTheme? other) => other == null
      ? this
      : WBDetailRowTheme(
          valueColor: other.valueColor ?? valueColor,
          emphasized: other.emphasized ?? emphasized,
          axis: other.axis ?? axis,
          padding: other.padding ?? padding,
          labelStyle: labelStyle?.merge(other.labelStyle) ?? other.labelStyle,
          valueStyle: valueStyle?.merge(other.valueStyle) ?? other.valueStyle,
          labelFlex: other.labelFlex ?? labelFlex,
          valueFlex: other.valueFlex ?? valueFlex,
          iconSize: other.iconSize ?? iconSize,
          iconColor: other.iconColor ?? iconColor,
          iconSpacing: other.iconSpacing ?? iconSpacing,
          valueIconSpacing: other.valueIconSpacing ?? valueIconSpacing,
          spacing: other.spacing ?? spacing,
          verticalSpacing: other.verticalSpacing ?? verticalSpacing,
        );
  @override
  WBDetailRowTheme copyWith({
    Color? valueColor,
    bool? emphasized,
    WBDetailAxis? axis,
    EdgeInsetsGeometry? padding,
    TextStyle? labelStyle,
    TextStyle? valueStyle,
    int? labelFlex,
    int? valueFlex,
    double? iconSize,
    Color? iconColor,
    double? iconSpacing,
    double? valueIconSpacing,
    double? spacing,
    double? verticalSpacing,
  }) => WBDetailRowTheme(
    valueColor: valueColor ?? this.valueColor,
    emphasized: emphasized ?? this.emphasized,
    axis: axis ?? this.axis,
    padding: padding ?? this.padding,
    labelStyle: labelStyle ?? this.labelStyle,
    valueStyle: valueStyle ?? this.valueStyle,
    labelFlex: labelFlex ?? this.labelFlex,
    valueFlex: valueFlex ?? this.valueFlex,
    iconSize: iconSize ?? this.iconSize,
    iconColor: iconColor ?? this.iconColor,
    iconSpacing: iconSpacing ?? this.iconSpacing,
    valueIconSpacing: valueIconSpacing ?? this.valueIconSpacing,
    spacing: spacing ?? this.spacing,
    verticalSpacing: verticalSpacing ?? this.verticalSpacing,
  );
  @override
  List<Object?> get values => [
    valueColor,
    emphasized,
    axis,
    padding,
    labelStyle,
    valueStyle,
    labelFlex,
    valueFlex,
    iconSize,
    iconColor,
    iconSpacing,
    valueIconSpacing,
    spacing,
    verticalSpacing,
  ];
}
