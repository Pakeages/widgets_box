import 'package:material_ui/material_ui.dart';
import 'package:widgets_box/widgets_box.dart';

/// Sparse presentation defaults. Null fields inherit from the enclosing scope.
@immutable
class WBEnvironmentSwitcherTheme
    extends WBComponentTheme<WBEnvironmentSwitcherTheme> {
  const WBEnvironmentSwitcherTheme({
    this.decoration,
    this.style,
    this.dropdownColor,
    this.iconEnabledColor,
    this.iconDisabledColor,
    this.iconSize,
    this.itemHeight,
    this.menuMaxHeight,
    this.menuWidth,
    this.isExpanded,
    this.isDense,
    this.alignment,
    this.borderRadius,
    this.padding,
  });
  final InputDecoration? decoration;
  final TextStyle? style;
  final Color? dropdownColor;
  final Color? iconEnabledColor;
  final Color? iconDisabledColor;
  final double? iconSize;
  final double? itemHeight;
  final double? menuMaxHeight;
  final double? menuWidth;
  final bool? isExpanded;
  final bool? isDense;
  final AlignmentGeometry? alignment;
  final BorderRadius? borderRadius;
  final EdgeInsetsGeometry? padding;

  @override
  WBEnvironmentSwitcherTheme merge(WBEnvironmentSwitcherTheme? other) =>
      other == null
      ? this
      : WBEnvironmentSwitcherTheme(
          decoration: decoration == null
              ? other.decoration
              : WBInputTheme.mergeDecoration(other.decoration, decoration!),
          style: style?.merge(other.style) ?? other.style,
          dropdownColor: other.dropdownColor ?? dropdownColor,
          iconEnabledColor: other.iconEnabledColor ?? iconEnabledColor,
          iconDisabledColor: other.iconDisabledColor ?? iconDisabledColor,
          iconSize: other.iconSize ?? iconSize,
          itemHeight: other.itemHeight ?? itemHeight,
          menuMaxHeight: other.menuMaxHeight ?? menuMaxHeight,
          menuWidth: other.menuWidth ?? menuWidth,
          isExpanded: other.isExpanded ?? isExpanded,
          isDense: other.isDense ?? isDense,
          alignment: other.alignment ?? alignment,
          borderRadius: other.borderRadius ?? borderRadius,
          padding: other.padding ?? padding,
        );

  @override
  List<Object?> get values => [
    decoration,
    style,
    dropdownColor,
    iconEnabledColor,
    iconDisabledColor,
    iconSize,
    itemHeight,
    menuMaxHeight,
    menuWidth,
    isExpanded,
    isDense,
    alignment,
    borderRadius,
    padding,
  ];
}
