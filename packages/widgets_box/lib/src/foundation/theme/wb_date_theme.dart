import 'package:material_ui/material_ui.dart';

import 'wb_component_theme.dart';
import 'wb_input_theme.dart';

/// Sparse presentation defaults for Date.
class WBDateTheme extends WBComponentTheme<WBDateTheme> {
  const WBDateTheme({
    this.style,
    this.hintStyle,
    this.decoration,
    this.pattern,
    this.prefixIcon,
    this.labelGap,
    this.initialEntryMode,
    this.initialDatePickerMode,
    this.pickerBuilder,
    this.barrierColor,
    this.barrierDismissible,
    this.useRootNavigator,
    this.locale,
    this.textDirection,
    this.helpText,
    this.cancelText,
    this.confirmText,
  });
  final TextStyle? style;
  final TextStyle? hintStyle;
  final InputDecoration? decoration;
  final String? pattern;
  final Widget? prefixIcon;
  final double? labelGap;
  final DatePickerEntryMode? initialEntryMode;
  final DatePickerMode? initialDatePickerMode;
  final TransitionBuilder? pickerBuilder;
  final Color? barrierColor;
  final bool? barrierDismissible;
  final bool? useRootNavigator;
  final Locale? locale;
  final TextDirection? textDirection;
  final String? helpText;
  final String? cancelText;
  final String? confirmText;
  @override
  WBDateTheme merge(WBDateTheme? other) => WBDateTheme(
    style: style?.merge(other?.style) ?? other?.style,
    hintStyle: hintStyle?.merge(other?.hintStyle) ?? other?.hintStyle,
    decoration: decoration == null
        ? other?.decoration
        : WBInputTheme.mergeDecoration(other?.decoration, decoration!),
    pattern: other?.pattern ?? pattern,
    prefixIcon: other?.prefixIcon ?? prefixIcon,
    labelGap: other?.labelGap ?? labelGap,
    initialEntryMode: other?.initialEntryMode ?? initialEntryMode,
    initialDatePickerMode:
        other?.initialDatePickerMode ?? initialDatePickerMode,
    pickerBuilder: other?.pickerBuilder ?? pickerBuilder,
    barrierColor: other?.barrierColor ?? barrierColor,
    barrierDismissible: other?.barrierDismissible ?? barrierDismissible,
    useRootNavigator: other?.useRootNavigator ?? useRootNavigator,
    locale: other?.locale ?? locale,
    textDirection: other?.textDirection ?? textDirection,
    helpText: other?.helpText ?? helpText,
    cancelText: other?.cancelText ?? cancelText,
    confirmText: other?.confirmText ?? confirmText,
  );
  @override
  List<Object?> get values => [
    style,
    hintStyle,
    decoration,
    pattern,
    prefixIcon,
    labelGap,
    initialEntryMode,
    initialDatePickerMode,
    pickerBuilder,
    barrierColor,
    barrierDismissible,
    useRootNavigator,
    locale,
    textDirection,
    helpText,
    cancelText,
    confirmText,
  ];
}
