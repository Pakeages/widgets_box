import 'package:material_ui/material_ui.dart';

import 'wb_component_theme.dart';

/// Sparse presentation defaults for WBHorizontalList. Null fields inherit.
@immutable
class WBHorizontalListTheme extends WBComponentTheme<WBHorizontalListTheme> {
  final double? spacing;
  final TextStyle? emptyStyle;
  final double? height;
  final EdgeInsetsGeometry? padding;
  final ScrollPhysics? physics;
  const WBHorizontalListTheme({
    this.spacing,
    this.emptyStyle,
    this.height,
    this.padding,
    this.physics,
  });
  @override
  WBHorizontalListTheme merge(WBHorizontalListTheme? other) => other == null
      ? this
      : WBHorizontalListTheme(
          spacing: other.spacing ?? spacing,
          emptyStyle: emptyStyle?.merge(other.emptyStyle) ?? other.emptyStyle,
          height: other.height ?? height,
          padding: other.padding ?? padding,
          physics: other.physics ?? physics,
        );
  @override
  WBHorizontalListTheme copyWith({
    double? spacing,
    TextStyle? emptyStyle,
    double? height,
    EdgeInsetsGeometry? padding,
    ScrollPhysics? physics,
  }) => WBHorizontalListTheme(
    spacing: spacing ?? this.spacing,
    emptyStyle: emptyStyle ?? this.emptyStyle,
    height: height ?? this.height,
    padding: padding ?? this.padding,
    physics: physics ?? this.physics,
  );
  @override
  List<Object?> get values => [spacing, emptyStyle, height, padding, physics];
}
