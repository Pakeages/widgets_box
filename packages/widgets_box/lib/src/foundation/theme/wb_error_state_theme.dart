import 'package:material_ui/material_ui.dart';

import 'wb_component_theme.dart';

/// Sparse presentation defaults for WBErrorState. Null fields inherit.
@immutable
class WBErrorStateTheme extends WBComponentTheme<WBErrorStateTheme> {
  final IconData? icon;
  final Color? iconColor;
  final double? iconSize;
  final TextStyle? titleStyle;
  final EdgeInsetsGeometry? padding;
  final double? spacing;
  const WBErrorStateTheme({
    this.icon,
    this.iconColor,
    this.iconSize,
    this.titleStyle,
    this.padding,
    this.spacing,
  });
  @override
  WBErrorStateTheme merge(WBErrorStateTheme? other) => other == null
      ? this
      : WBErrorStateTheme(
          icon: other.icon ?? icon,
          iconColor: other.iconColor ?? iconColor,
          iconSize: other.iconSize ?? iconSize,
          titleStyle: titleStyle?.merge(other.titleStyle) ?? other.titleStyle,
          padding: other.padding ?? padding,
          spacing: other.spacing ?? spacing,
        );
  @override
  WBErrorStateTheme copyWith({
    IconData? icon,
    Color? iconColor,
    double? iconSize,
    TextStyle? titleStyle,
    EdgeInsetsGeometry? padding,
    double? spacing,
  }) => WBErrorStateTheme(
    icon: icon ?? this.icon,
    iconColor: iconColor ?? this.iconColor,
    iconSize: iconSize ?? this.iconSize,
    titleStyle: titleStyle ?? this.titleStyle,
    padding: padding ?? this.padding,
    spacing: spacing ?? this.spacing,
  );
  @override
  List<Object?> get values => [
    icon,
    iconColor,
    iconSize,
    titleStyle,
    padding,
    spacing,
  ];
}
