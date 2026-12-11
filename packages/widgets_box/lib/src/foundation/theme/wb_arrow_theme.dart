import 'package:material_ui/material_ui.dart';

import 'wb_component_theme.dart';

/// Sparse presentation defaults for [WBArrow]. Null fields inherit.
@immutable
class WBArrowTheme extends WBComponentTheme<WBArrowTheme> {
  final double? size;
  final Color? color;
  const WBArrowTheme({this.size, this.color});
  @override
  WBArrowTheme merge(WBArrowTheme? other) => other == null
      ? this
      : WBArrowTheme(size: other.size ?? size, color: other.color ?? color);
  @override
  WBArrowTheme copyWith({double? size, Color? color}) =>
      merge(WBArrowTheme(size: size, color: color));
  @override
  List<Object?> get values => [size, color];
}
