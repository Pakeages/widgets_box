import 'package:material_ui/material_ui.dart';

import 'wb_component_theme.dart';

/// Sparse presentation defaults for FieldLabel.
class WBFieldLabelTheme extends WBComponentTheme<WBFieldLabelTheme> {
  const WBFieldLabelTheme({
    this.style,
    this.requiredColor,
    this.padding,
    this.spacing,
  });
  final TextStyle? style;
  final Color? requiredColor;
  final EdgeInsetsGeometry? padding;
  final double? spacing;
  @override
  WBFieldLabelTheme merge(WBFieldLabelTheme? other) => WBFieldLabelTheme(
    style: style?.merge(other?.style) ?? other?.style,
    requiredColor: other?.requiredColor ?? requiredColor,
    padding: other?.padding ?? padding,
    spacing: other?.spacing ?? spacing,
  );
  @override
  List<Object?> get values => [style, requiredColor, padding, spacing];
}
