import 'package:material_ui/material_ui.dart';

import 'wb_component_theme.dart';

/// Sparse presentation defaults for WBPageDots. Null fields inherit.
@immutable
class WBPageDotsTheme extends WBComponentTheme<WBPageDotsTheme> {
  final Color? activeColor;
  final Color? color;
  final double? dotSize;
  final double? activeWidth;
  final double? spacing;
  final Duration? duration;
  final Curve? curve;
  const WBPageDotsTheme({
    this.activeColor,
    this.color,
    this.dotSize,
    this.activeWidth,
    this.spacing,
    this.duration,
    this.curve,
  });
  @override
  WBPageDotsTheme merge(WBPageDotsTheme? other) => other == null
      ? this
      : WBPageDotsTheme(
          activeColor: other.activeColor ?? activeColor,
          color: other.color ?? color,
          dotSize: other.dotSize ?? dotSize,
          activeWidth: other.activeWidth ?? activeWidth,
          spacing: other.spacing ?? spacing,
          duration: other.duration ?? duration,
          curve: other.curve ?? curve,
        );
  @override
  WBPageDotsTheme copyWith({
    Color? activeColor,
    Color? color,
    double? dotSize,
    double? activeWidth,
    double? spacing,
    Duration? duration,
    Curve? curve,
  }) => WBPageDotsTheme(
    activeColor: activeColor ?? this.activeColor,
    color: color ?? this.color,
    dotSize: dotSize ?? this.dotSize,
    activeWidth: activeWidth ?? this.activeWidth,
    spacing: spacing ?? this.spacing,
    duration: duration ?? this.duration,
    curve: curve ?? this.curve,
  );
  @override
  List<Object?> get values => [
    activeColor,
    color,
    dotSize,
    activeWidth,
    spacing,
    duration,
    curve,
  ];
}
