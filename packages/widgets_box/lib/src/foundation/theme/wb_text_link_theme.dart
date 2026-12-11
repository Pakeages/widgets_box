import 'package:material_ui/material_ui.dart';

import 'wb_component_theme.dart';

@immutable
class WBTextLinkTheme extends WBComponentTheme<WBTextLinkTheme> {
  final TextStyle? textStyle;
  final TextStyle? actionStyle;
  final Color? actionColor;
  final MainAxisAlignment? alignment;
  final double? spacing;
  final EdgeInsetsGeometry? actionPadding;
  const WBTextLinkTheme({
    this.textStyle,
    this.actionStyle,
    this.actionColor,
    this.alignment,
    this.spacing,
    this.actionPadding,
  });
  @override
  WBTextLinkTheme merge(WBTextLinkTheme? other) => other == null
      ? this
      : WBTextLinkTheme(
          textStyle: textStyle?.merge(other.textStyle) ?? other.textStyle,
          actionStyle:
              actionStyle?.merge(other.actionStyle) ?? other.actionStyle,
          actionColor: other.actionColor ?? actionColor,
          alignment: other.alignment ?? alignment,
          spacing: other.spacing ?? spacing,
          actionPadding: other.actionPadding ?? actionPadding,
        );
  @override
  WBTextLinkTheme copyWith({
    TextStyle? textStyle,
    TextStyle? actionStyle,
    Color? actionColor,
    MainAxisAlignment? alignment,
    double? spacing,
    EdgeInsetsGeometry? actionPadding,
  }) => merge(
    WBTextLinkTheme(
      textStyle: textStyle,
      actionStyle: actionStyle,
      actionColor: actionColor,
      alignment: alignment,
      spacing: spacing,
      actionPadding: actionPadding,
    ),
  );
  @override
  List<Object?> get values => [
    textStyle,
    actionStyle,
    actionColor,
    alignment,
    spacing,
    actionPadding,
  ];
}
