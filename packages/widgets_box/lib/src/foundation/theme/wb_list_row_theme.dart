import 'package:material_ui/material_ui.dart';

import 'wb_component_theme.dart';

/// Sparse presentation defaults for WBListRow. Null fields inherit.
@immutable
class WBListRowTheme extends WBComponentTheme<WBListRowTheme> {
  final EdgeInsetsGeometry? padding;
  final TextStyle? titleStyle;
  final TextStyle? subtitleStyle;
  final bool? bordered;
  final Color? backgroundColor;
  final double? borderRadius;
  final double? leadingSpacing;
  final double? trailingSpacing;
  final double? subtitleSpacing;
  final Color? borderColor;
  final double? borderWidth;
  final Color? selectedColor;
  final double? selectedOpacity;
  const WBListRowTheme({
    this.padding,
    this.titleStyle,
    this.subtitleStyle,
    this.bordered,
    this.backgroundColor,
    this.borderRadius,
    this.leadingSpacing,
    this.trailingSpacing,
    this.subtitleSpacing,
    this.borderColor,
    this.borderWidth,
    this.selectedColor,
    this.selectedOpacity,
  });
  @override
  WBListRowTheme merge(WBListRowTheme? other) => other == null
      ? this
      : WBListRowTheme(
          padding: other.padding ?? padding,
          titleStyle: titleStyle?.merge(other.titleStyle) ?? other.titleStyle,
          subtitleStyle:
              subtitleStyle?.merge(other.subtitleStyle) ?? other.subtitleStyle,
          bordered: other.bordered ?? bordered,
          backgroundColor: other.backgroundColor ?? backgroundColor,
          borderRadius: other.borderRadius ?? borderRadius,
          leadingSpacing: other.leadingSpacing ?? leadingSpacing,
          trailingSpacing: other.trailingSpacing ?? trailingSpacing,
          subtitleSpacing: other.subtitleSpacing ?? subtitleSpacing,
          borderColor: other.borderColor ?? borderColor,
          borderWidth: other.borderWidth ?? borderWidth,
          selectedColor: other.selectedColor ?? selectedColor,
          selectedOpacity: other.selectedOpacity ?? selectedOpacity,
        );
  @override
  WBListRowTheme copyWith({
    EdgeInsetsGeometry? padding,
    TextStyle? titleStyle,
    TextStyle? subtitleStyle,
    bool? bordered,
    Color? backgroundColor,
    double? borderRadius,
    double? leadingSpacing,
    double? trailingSpacing,
    double? subtitleSpacing,
    Color? borderColor,
    double? borderWidth,
    Color? selectedColor,
    double? selectedOpacity,
  }) => WBListRowTheme(
    padding: padding ?? this.padding,
    titleStyle: titleStyle ?? this.titleStyle,
    subtitleStyle: subtitleStyle ?? this.subtitleStyle,
    bordered: bordered ?? this.bordered,
    backgroundColor: backgroundColor ?? this.backgroundColor,
    borderRadius: borderRadius ?? this.borderRadius,
    leadingSpacing: leadingSpacing ?? this.leadingSpacing,
    trailingSpacing: trailingSpacing ?? this.trailingSpacing,
    subtitleSpacing: subtitleSpacing ?? this.subtitleSpacing,
    borderColor: borderColor ?? this.borderColor,
    borderWidth: borderWidth ?? this.borderWidth,
    selectedColor: selectedColor ?? this.selectedColor,
    selectedOpacity: selectedOpacity ?? this.selectedOpacity,
  );
  @override
  List<Object?> get values => [
    padding,
    titleStyle,
    subtitleStyle,
    bordered,
    backgroundColor,
    borderRadius,
    leadingSpacing,
    trailingSpacing,
    subtitleSpacing,
    borderColor,
    borderWidth,
    selectedColor,
    selectedOpacity,
  ];
}
