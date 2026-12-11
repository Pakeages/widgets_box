import 'wb_button_style_merge.dart';
import 'wb_component_theme.dart';

import 'package:material_ui/material_ui.dart';

/// Styling defaults for [WBButton] and friends, resolved through
/// [WBTheme]. Every field is optional; a null field falls back
/// to [WBThemeData] and then to the widget's built-in default.
@immutable
class WBButtonTheme extends WBComponentTheme<WBButtonTheme> {
  final double? width;
  final double? height;
  final double? radius;
  final EdgeInsetsGeometry? contentPadding;

  /// Foreground (label/icon) color used while the button is disabled.
  final Color? disableLabelColor;

  final ButtonStyle? style;
  final ButtonStyle? primaryStyle;
  final ButtonStyle? secondaryStyle;
  final ButtonStyle? tertiaryStyle;
  final ButtonStyle? destructiveStyle;
  final ButtonStyle? iconStyle;
  final ButtonStyle? socialStyle;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final Color? disabledBackgroundColor;
  final Color? borderColor;
  final Gradient? gradient;
  final bool? gradientEnabled;
  final TextStyle? labelStyle;
  final double? elevation;
  final double? iconGap;
  final bool? iconAtEnd;
  final double? indicatorSize;
  final double? indicatorStrokeWidth;
  final WidgetBuilder? loadingBuilder;

  const WBButtonTheme({
    this.width,
    this.height,
    this.radius,
    this.contentPadding,
    this.disableLabelColor,
    this.style,
    this.primaryStyle,
    this.secondaryStyle,
    this.tertiaryStyle,
    this.destructiveStyle,
    this.iconStyle,
    this.socialStyle,
    this.backgroundColor,
    this.foregroundColor,
    this.disabledBackgroundColor,
    this.borderColor,
    this.gradient,
    this.gradientEnabled,
    this.labelStyle,
    this.elevation,
    this.iconGap,
    this.iconAtEnd,
    this.indicatorSize,
    this.indicatorStrokeWidth,
    this.loadingBuilder,
  });

  @override
  WBButtonTheme merge(WBButtonTheme? other) => other == null
      ? this
      : WBButtonTheme(
          width: other.width ?? width,
          height: other.height ?? height,
          radius: other.radius ?? radius,
          contentPadding: other.contentPadding ?? contentPadding,
          disableLabelColor: other.disableLabelColor ?? disableLabelColor,
          style: style?.inherit(other.style) ?? other.style,
          primaryStyle:
              primaryStyle?.inherit(other.primaryStyle) ?? other.primaryStyle,
          secondaryStyle:
              secondaryStyle?.inherit(other.secondaryStyle) ??
              other.secondaryStyle,
          tertiaryStyle:
              tertiaryStyle?.inherit(other.tertiaryStyle) ??
              other.tertiaryStyle,
          destructiveStyle:
              destructiveStyle?.inherit(other.destructiveStyle) ??
              other.destructiveStyle,
          iconStyle: iconStyle?.inherit(other.iconStyle) ?? other.iconStyle,
          socialStyle:
              socialStyle?.inherit(other.socialStyle) ?? other.socialStyle,
          backgroundColor: other.backgroundColor ?? backgroundColor,
          foregroundColor: other.foregroundColor ?? foregroundColor,
          disabledBackgroundColor:
              other.disabledBackgroundColor ?? disabledBackgroundColor,
          borderColor: other.borderColor ?? borderColor,
          gradient: other.gradient ?? gradient,
          gradientEnabled: other.gradientEnabled ?? gradientEnabled,
          labelStyle: labelStyle?.merge(other.labelStyle) ?? other.labelStyle,
          elevation: other.elevation ?? elevation,
          iconGap: other.iconGap ?? iconGap,
          iconAtEnd: other.iconAtEnd ?? iconAtEnd,
          indicatorSize: other.indicatorSize ?? indicatorSize,
          indicatorStrokeWidth:
              other.indicatorStrokeWidth ?? indicatorStrokeWidth,
          loadingBuilder: other.loadingBuilder ?? loadingBuilder,
        );

  @override
  WBButtonTheme copyWith({
    double? width,
    double? height,
    double? radius,
    EdgeInsetsGeometry? contentPadding,
    Color? disableLabelColor,
    ButtonStyle? style,
    ButtonStyle? primaryStyle,
    ButtonStyle? secondaryStyle,
    ButtonStyle? tertiaryStyle,
    ButtonStyle? destructiveStyle,
    ButtonStyle? iconStyle,
    ButtonStyle? socialStyle,
    Color? backgroundColor,
    Color? foregroundColor,
    Color? disabledBackgroundColor,
    Color? borderColor,
    Gradient? gradient,
    bool? gradientEnabled,
    TextStyle? labelStyle,
    double? elevation,
    double? iconGap,
    bool? iconAtEnd,
    double? indicatorSize,
    double? indicatorStrokeWidth,
    WidgetBuilder? loadingBuilder,
  }) => merge(
    WBButtonTheme(
      width: width,
      height: height,
      radius: radius,
      contentPadding: contentPadding,
      disableLabelColor: disableLabelColor,
      style: style,
      primaryStyle: primaryStyle,
      secondaryStyle: secondaryStyle,
      tertiaryStyle: tertiaryStyle,
      destructiveStyle: destructiveStyle,
      iconStyle: iconStyle,
      socialStyle: socialStyle,
      backgroundColor: backgroundColor,
      foregroundColor: foregroundColor,
      disabledBackgroundColor: disabledBackgroundColor,
      borderColor: borderColor,
      gradient: gradient,
      gradientEnabled: gradientEnabled,
      labelStyle: labelStyle,
      elevation: elevation,
      iconGap: iconGap,
      iconAtEnd: iconAtEnd,
      indicatorSize: indicatorSize,
      indicatorStrokeWidth: indicatorStrokeWidth,
      loadingBuilder: loadingBuilder,
    ),
  );

  @override
  List<Object?> get values => [
    width,
    height,
    radius,
    contentPadding,
    disableLabelColor,
    style,
    primaryStyle,
    secondaryStyle,
    tertiaryStyle,
    destructiveStyle,
    iconStyle,
    socialStyle,
    backgroundColor,
    foregroundColor,
    disabledBackgroundColor,
    borderColor,
    gradient,
    gradientEnabled,
    labelStyle,
    elevation,
    iconGap,
    iconAtEnd,
    indicatorSize,
    indicatorStrokeWidth,
    loadingBuilder,
  ];
}
