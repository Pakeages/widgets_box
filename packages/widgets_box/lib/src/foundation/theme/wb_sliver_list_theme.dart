import 'package:material_ui/material_ui.dart';

import 'wb_component_theme.dart';

/// Sparse presentation defaults for WBSliverList. Null fields inherit.
@immutable
class WBSliverListTheme extends WBComponentTheme<WBSliverListTheme> {
  final double? spacing;
  final EdgeInsetsGeometry? emptyPadding;
  final TextStyle? emptyStyle;
  const WBSliverListTheme({this.spacing, this.emptyPadding, this.emptyStyle});
  @override
  WBSliverListTheme merge(WBSliverListTheme? other) => other == null
      ? this
      : WBSliverListTheme(
          spacing: other.spacing ?? spacing,
          emptyPadding: other.emptyPadding ?? emptyPadding,
          emptyStyle: emptyStyle?.merge(other.emptyStyle) ?? other.emptyStyle,
        );
  @override
  WBSliverListTheme copyWith({
    double? spacing,
    EdgeInsetsGeometry? emptyPadding,
    TextStyle? emptyStyle,
  }) => WBSliverListTheme(
    spacing: spacing ?? this.spacing,
    emptyPadding: emptyPadding ?? this.emptyPadding,
    emptyStyle: emptyStyle ?? this.emptyStyle,
  );
  @override
  List<Object?> get values => [spacing, emptyPadding, emptyStyle];
}
