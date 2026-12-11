import 'package:material_ui/material_ui.dart';

import 'wb_component_theme.dart';

/// Sparse presentation defaults for WBEmptyState. Null fields inherit.
@immutable
class WBEmptyStateTheme extends WBComponentTheme<WBEmptyStateTheme> {
  /// Optional shared illustration. Titles, data and actions stay instance-owned.
  final Widget? illustration;
  final EdgeInsetsGeometry? padding;
  final TextStyle? titleStyle;
  final TextStyle? subtitleStyle;
  final TextAlign? textAlign;
  final double? spacing;
  const WBEmptyStateTheme({
    this.illustration,
    this.padding,
    this.titleStyle,
    this.subtitleStyle,
    this.textAlign,
    this.spacing,
  });
  @override
  WBEmptyStateTheme merge(WBEmptyStateTheme? other) => other == null
      ? this
      : WBEmptyStateTheme(
          illustration: other.illustration ?? illustration,
          padding: other.padding ?? padding,
          titleStyle: titleStyle?.merge(other.titleStyle) ?? other.titleStyle,
          subtitleStyle:
              subtitleStyle?.merge(other.subtitleStyle) ?? other.subtitleStyle,
          textAlign: other.textAlign ?? textAlign,
          spacing: other.spacing ?? spacing,
        );
  @override
  WBEmptyStateTheme copyWith({
    Widget? illustration,
    EdgeInsetsGeometry? padding,
    TextStyle? titleStyle,
    TextStyle? subtitleStyle,
    TextAlign? textAlign,
    double? spacing,
  }) => WBEmptyStateTheme(
    illustration: illustration ?? this.illustration,
    padding: padding ?? this.padding,
    titleStyle: titleStyle ?? this.titleStyle,
    subtitleStyle: subtitleStyle ?? this.subtitleStyle,
    textAlign: textAlign ?? this.textAlign,
    spacing: spacing ?? this.spacing,
  );
  @override
  List<Object?> get values => [
    illustration,
    padding,
    titleStyle,
    subtitleStyle,
    textAlign,
    spacing,
  ];
}
