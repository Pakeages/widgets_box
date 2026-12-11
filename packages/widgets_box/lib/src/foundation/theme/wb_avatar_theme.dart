import 'package:material_ui/material_ui.dart';

import 'wb_component_theme.dart';

/// Sparse presentation defaults for WBAvatar. Null fields inherit.
@immutable
class WBAvatarTheme extends WBComponentTheme<WBAvatarTheme> {
  final double? size;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final TextStyle? textStyle;
  final Clip? clipBehavior;
  const WBAvatarTheme({
    this.size,
    this.backgroundColor,
    this.foregroundColor,
    this.textStyle,
    this.clipBehavior,
  });
  @override
  WBAvatarTheme merge(WBAvatarTheme? other) => other == null
      ? this
      : WBAvatarTheme(
          size: other.size ?? size,
          backgroundColor: other.backgroundColor ?? backgroundColor,
          foregroundColor: other.foregroundColor ?? foregroundColor,
          textStyle: textStyle?.merge(other.textStyle) ?? other.textStyle,
          clipBehavior: other.clipBehavior ?? clipBehavior,
        );
  @override
  WBAvatarTheme copyWith({
    double? size,
    Color? backgroundColor,
    Color? foregroundColor,
    TextStyle? textStyle,
    Clip? clipBehavior,
  }) => WBAvatarTheme(
    size: size ?? this.size,
    backgroundColor: backgroundColor ?? this.backgroundColor,
    foregroundColor: foregroundColor ?? this.foregroundColor,
    textStyle: textStyle ?? this.textStyle,
    clipBehavior: clipBehavior ?? this.clipBehavior,
  );
  @override
  List<Object?> get values => [
    size,
    backgroundColor,
    foregroundColor,
    textStyle,
    clipBehavior,
  ];
}
