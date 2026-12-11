import 'package:material_ui/material_ui.dart';

import 'wb_component_theme.dart';

/// Sparse presentation defaults for WBSectionHeader. Null fields inherit.
@immutable
class WBSectionHeaderTheme extends WBComponentTheme<WBSectionHeaderTheme> {
  final TextStyle? titleStyle;
  final TextStyle? subtitleStyle;
  final bool? upperCase;
  final EdgeInsetsGeometry? padding;
  final Color? actionColor;
  final TextStyle? actionStyle;
  final EdgeInsetsGeometry? actionPadding;
  final double? actionRadius;
  final double? leadingSpacing;
  final double? badgeSpacing;
  final double? subtitleSpacing;
  const WBSectionHeaderTheme({
    this.titleStyle,
    this.subtitleStyle,
    this.upperCase,
    this.padding,
    this.actionColor,
    this.actionStyle,
    this.actionPadding,
    this.actionRadius,
    this.leadingSpacing,
    this.badgeSpacing,
    this.subtitleSpacing,
  });
  @override
  WBSectionHeaderTheme merge(WBSectionHeaderTheme? other) => other == null
      ? this
      : WBSectionHeaderTheme(
          titleStyle: titleStyle?.merge(other.titleStyle) ?? other.titleStyle,
          subtitleStyle:
              subtitleStyle?.merge(other.subtitleStyle) ?? other.subtitleStyle,
          upperCase: other.upperCase ?? upperCase,
          padding: other.padding ?? padding,
          actionColor: other.actionColor ?? actionColor,
          actionStyle:
              actionStyle?.merge(other.actionStyle) ?? other.actionStyle,
          actionPadding: other.actionPadding ?? actionPadding,
          actionRadius: other.actionRadius ?? actionRadius,
          leadingSpacing: other.leadingSpacing ?? leadingSpacing,
          badgeSpacing: other.badgeSpacing ?? badgeSpacing,
          subtitleSpacing: other.subtitleSpacing ?? subtitleSpacing,
        );
  @override
  WBSectionHeaderTheme copyWith({
    TextStyle? titleStyle,
    TextStyle? subtitleStyle,
    bool? upperCase,
    EdgeInsetsGeometry? padding,
    Color? actionColor,
    TextStyle? actionStyle,
    EdgeInsetsGeometry? actionPadding,
    double? actionRadius,
    double? leadingSpacing,
    double? badgeSpacing,
    double? subtitleSpacing,
  }) => WBSectionHeaderTheme(
    titleStyle: titleStyle ?? this.titleStyle,
    subtitleStyle: subtitleStyle ?? this.subtitleStyle,
    upperCase: upperCase ?? this.upperCase,
    padding: padding ?? this.padding,
    actionColor: actionColor ?? this.actionColor,
    actionStyle: actionStyle ?? this.actionStyle,
    actionPadding: actionPadding ?? this.actionPadding,
    actionRadius: actionRadius ?? this.actionRadius,
    leadingSpacing: leadingSpacing ?? this.leadingSpacing,
    badgeSpacing: badgeSpacing ?? this.badgeSpacing,
    subtitleSpacing: subtitleSpacing ?? this.subtitleSpacing,
  );
  @override
  List<Object?> get values => [
    titleStyle,
    subtitleStyle,
    upperCase,
    padding,
    actionColor,
    actionStyle,
    actionPadding,
    actionRadius,
    leadingSpacing,
    badgeSpacing,
    subtitleSpacing,
  ];
}
