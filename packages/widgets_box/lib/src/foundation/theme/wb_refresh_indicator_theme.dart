import 'package:material_ui/material_ui.dart';

import 'wb_component_theme.dart';

/// Sparse presentation defaults for WBRefreshIndicator. Null fields inherit.
@immutable
class WBRefreshIndicatorTheme
    extends WBComponentTheme<WBRefreshIndicatorTheme> {
  final Color? color;
  final Color? backgroundColor;
  final double? displacement;
  final double? edgeOffset;
  final double? strokeWidth;
  final RefreshIndicatorTriggerMode? triggerMode;
  const WBRefreshIndicatorTheme({
    this.color,
    this.backgroundColor,
    this.displacement,
    this.edgeOffset,
    this.strokeWidth,
    this.triggerMode,
  });
  @override
  WBRefreshIndicatorTheme merge(WBRefreshIndicatorTheme? other) => other == null
      ? this
      : WBRefreshIndicatorTheme(
          color: other.color ?? color,
          backgroundColor: other.backgroundColor ?? backgroundColor,
          displacement: other.displacement ?? displacement,
          edgeOffset: other.edgeOffset ?? edgeOffset,
          strokeWidth: other.strokeWidth ?? strokeWidth,
          triggerMode: other.triggerMode ?? triggerMode,
        );
  @override
  WBRefreshIndicatorTheme copyWith({
    Color? color,
    Color? backgroundColor,
    double? displacement,
    double? edgeOffset,
    double? strokeWidth,
    RefreshIndicatorTriggerMode? triggerMode,
  }) => WBRefreshIndicatorTheme(
    color: color ?? this.color,
    backgroundColor: backgroundColor ?? this.backgroundColor,
    displacement: displacement ?? this.displacement,
    edgeOffset: edgeOffset ?? this.edgeOffset,
    strokeWidth: strokeWidth ?? this.strokeWidth,
    triggerMode: triggerMode ?? this.triggerMode,
  );
  @override
  List<Object?> get values => [
    color,
    backgroundColor,
    displacement,
    edgeOffset,
    strokeWidth,
    triggerMode,
  ];
}
