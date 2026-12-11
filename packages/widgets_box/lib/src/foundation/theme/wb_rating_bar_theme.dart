import 'package:material_ui/material_ui.dart';

import 'wb_component_theme.dart';

/// Sparse presentation defaults for [WBRatingBar]. Null fields inherit.
@immutable
class WBRatingBarTheme extends WBComponentTheme<WBRatingBarTheme> {
  final int? count;
  final double? size;
  final Color? color;
  final Color? unratedColor;
  final double? spacing;
  final bool? allowHalf;
  const WBRatingBarTheme({
    this.count,
    this.size,
    this.color,
    this.unratedColor,
    this.spacing,
    this.allowHalf,
  });
  @override
  WBRatingBarTheme merge(WBRatingBarTheme? other) => other == null
      ? this
      : WBRatingBarTheme(
          count: other.count ?? count,
          size: other.size ?? size,
          color: other.color ?? color,
          unratedColor: other.unratedColor ?? unratedColor,
          spacing: other.spacing ?? spacing,
          allowHalf: other.allowHalf ?? allowHalf,
        );
  @override
  WBRatingBarTheme copyWith({
    int? count,
    double? size,
    Color? color,
    Color? unratedColor,
    double? spacing,
    bool? allowHalf,
  }) => merge(
    WBRatingBarTheme(
      count: count,
      size: size,
      color: color,
      unratedColor: unratedColor,
      spacing: spacing,
      allowHalf: allowHalf,
    ),
  );
  @override
  List<Object?> get values => [
    count,
    size,
    color,
    unratedColor,
    spacing,
    allowHalf,
  ];
}
