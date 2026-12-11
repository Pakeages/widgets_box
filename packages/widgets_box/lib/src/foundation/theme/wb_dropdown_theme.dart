import 'package:material_ui/material_ui.dart';

import 'wb_component_theme.dart';
import 'wb_input_theme.dart';

/// Sparse presentation defaults for Dropdown.
class WBDropdownTheme extends WBComponentTheme<WBDropdownTheme> {
  const WBDropdownTheme({
    this.style,
    this.decoration,
    this.isExpanded,
    this.isDense,
    this.itemHeight,
    this.menuMaxHeight,
    this.iconSize,
    this.icon,
    this.iconEnabledColor,
    this.iconDisabledColor,
    this.dropdownColor,
    this.borderRadius,
    this.padding,
    this.alignment,
    this.autovalidateMode,
  });
  final TextStyle? style;
  final InputDecoration? decoration;
  final bool? isExpanded;
  final bool? isDense;
  final double? itemHeight;
  final double? menuMaxHeight;
  final double? iconSize;
  final Widget? icon;
  final Color? iconEnabledColor;
  final Color? iconDisabledColor;
  final Color? dropdownColor;
  final BorderRadius? borderRadius;
  final EdgeInsetsGeometry? padding;
  final AlignmentGeometry? alignment;
  final AutovalidateMode? autovalidateMode;
  @override
  WBDropdownTheme merge(WBDropdownTheme? other) => WBDropdownTheme(
    style: style?.merge(other?.style) ?? other?.style,
    decoration: decoration == null
        ? other?.decoration
        : WBInputTheme.mergeDecoration(other?.decoration, decoration!),
    isExpanded: other?.isExpanded ?? isExpanded,
    isDense: other?.isDense ?? isDense,
    itemHeight: other?.itemHeight ?? itemHeight,
    menuMaxHeight: other?.menuMaxHeight ?? menuMaxHeight,
    iconSize: other?.iconSize ?? iconSize,
    icon: other?.icon ?? icon,
    iconEnabledColor: other?.iconEnabledColor ?? iconEnabledColor,
    iconDisabledColor: other?.iconDisabledColor ?? iconDisabledColor,
    dropdownColor: other?.dropdownColor ?? dropdownColor,
    borderRadius: other?.borderRadius ?? borderRadius,
    padding: other?.padding ?? padding,
    alignment: other?.alignment ?? alignment,
    autovalidateMode: other?.autovalidateMode ?? autovalidateMode,
  );
  @override
  List<Object?> get values => [
    style,
    decoration,
    isExpanded,
    isDense,
    itemHeight,
    menuMaxHeight,
    iconSize,
    icon,
    iconEnabledColor,
    iconDisabledColor,
    dropdownColor,
    borderRadius,
    padding,
    alignment,
    autovalidateMode,
  ];
}
