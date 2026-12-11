import 'wb_toast_types.dart';
export 'wb_toast_types.dart';
import 'wb_component_theme.dart';

import 'package:material_ui/material_ui.dart';

/// Styling defaults for the smart toast, resolved through
/// [WBTheme]. Null fields fall back to the toast's built-in
/// defaults, so existing call sites keep their current appearance.
@immutable
class WBToastTheme extends WBComponentTheme<WBToastTheme> {
  /// Background color for success toasts.
  final Color? successColor;

  /// Background color for error toasts.
  final Color? errorColor;

  /// Text style for the toast message.
  final TextStyle? textStyle;

  /// Corner radius of the toast container.
  final double? radius;

  /// How long the toast stays on screen before auto-dismissing.
  final Duration? duration;

  /// Maximum number of message lines before truncating.
  final int? maxLines;

  final Color? infoColor;
  final Color? successForegroundColor;
  final Color? errorForegroundColor;
  final Color? infoForegroundColor;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final Duration? animationDuration;
  final AnimatedSwitcherTransitionBuilder? transitionBuilder;
  final WBToastPosition? position;

  const WBToastTheme({
    this.successColor,
    this.errorColor,
    this.textStyle,
    this.radius,
    this.duration,
    this.maxLines,
    this.infoColor,
    this.successForegroundColor,
    this.errorForegroundColor,
    this.infoForegroundColor,
    this.padding,
    this.margin,
    this.animationDuration,
    this.transitionBuilder,
    this.position,
  });

  @override
  WBToastTheme merge(WBToastTheme? other) => other == null
      ? this
      : WBToastTheme(
          successColor: other.successColor ?? successColor,
          errorColor: other.errorColor ?? errorColor,
          textStyle: textStyle?.merge(other.textStyle) ?? other.textStyle,
          radius: other.radius ?? radius,
          duration: other.duration ?? duration,
          maxLines: other.maxLines ?? maxLines,
          infoColor: other.infoColor ?? infoColor,
          successForegroundColor:
              other.successForegroundColor ?? successForegroundColor,
          errorForegroundColor:
              other.errorForegroundColor ?? errorForegroundColor,
          infoForegroundColor: other.infoForegroundColor ?? infoForegroundColor,
          padding: other.padding ?? padding,
          margin: other.margin ?? margin,
          animationDuration: other.animationDuration ?? animationDuration,
          transitionBuilder: other.transitionBuilder ?? transitionBuilder,
          position: other.position ?? position,
        );

  @override
  WBToastTheme copyWith({
    Color? successColor,
    Color? errorColor,
    TextStyle? textStyle,
    double? radius,
    Duration? duration,
    int? maxLines,
    Color? infoColor,
    Color? successForegroundColor,
    Color? errorForegroundColor,
    Color? infoForegroundColor,
    EdgeInsetsGeometry? padding,
    EdgeInsetsGeometry? margin,
    Duration? animationDuration,
    AnimatedSwitcherTransitionBuilder? transitionBuilder,
    WBToastPosition? position,
  }) => merge(
    WBToastTheme(
      successColor: successColor,
      errorColor: errorColor,
      textStyle: textStyle,
      radius: radius,
      duration: duration,
      maxLines: maxLines,
      infoColor: infoColor,
      successForegroundColor: successForegroundColor,
      errorForegroundColor: errorForegroundColor,
      infoForegroundColor: infoForegroundColor,
      padding: padding,
      margin: margin,
      animationDuration: animationDuration,
      transitionBuilder: transitionBuilder,
      position: position,
    ),
  );

  @override
  List<Object?> get values => [
    successColor,
    errorColor,
    textStyle,
    radius,
    duration,
    maxLines,
    infoColor,
    successForegroundColor,
    errorForegroundColor,
    infoForegroundColor,
    padding,
    margin,
    animationDuration,
    transitionBuilder,
    position,
  ];
}
