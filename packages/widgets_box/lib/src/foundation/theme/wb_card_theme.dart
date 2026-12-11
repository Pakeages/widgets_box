import 'wb_card_style.dart';
export 'wb_card_style.dart';
import 'wb_component_theme.dart';

import 'package:material_ui/material_ui.dart';

/// App-wide defaults for [WBCard], resolved through [WBTheme].
///
/// This is the "package defaults" layer of the Theme → config → local-override
/// hierarchy: an app sets its card radius/padding/border once here (mirroring
/// the `AppRadius`/`AppPadding` tokens every app currently copies), individual
/// cards override per-instance, and anything left null falls back to the
/// widget's built-in defaults / the Flutter [Theme]. Null fields never force a
/// value, so existing screens are unaffected until they opt in.
@immutable
class WBCardTheme extends WBComponentTheme<WBCardTheme> {
  /// Corner radius. Defaults to 16 when unset.
  final double? radius;

  /// Inner content padding. Defaults to `EdgeInsets.all(16)` when unset.
  final EdgeInsetsGeometry? padding;

  /// Background color. Falls back to `Theme.cardColor` when unset.
  final Color? color;

  /// Border color for the `bordered` style. Falls back to `Theme.dividerColor`.
  final Color? borderColor;

  /// Border stroke width for the `bordered` style. Defaults to 1.
  final double? borderWidth;

  /// Shadow color for the `elevated` style. Falls back to a soft neutral.
  final Color? shadowColor;

  /// Shadow blur radius for the `elevated` style. Defaults to 12.
  final double? elevation;

  final WBCardStyle? style;
  final EdgeInsetsGeometry? margin;
  final double? leadingSpacing;
  final CrossAxisAlignment? crossAxisAlignment;
  final double? width;
  final double? height;
  final AlignmentGeometry? alignment;
  final Clip? clipBehavior;
  final BoxConstraints? constraints;
  final double? imageSize;
  final double? mediaRadius;
  final double? statusTop;
  final double? statusEnd;
  final Offset? shadowOffset;

  const WBCardTheme({
    this.radius,
    this.padding,
    this.color,
    this.borderColor,
    this.borderWidth,
    this.shadowColor,
    this.elevation,
    this.style,
    this.margin,
    this.leadingSpacing,
    this.crossAxisAlignment,
    this.width,
    this.height,
    this.alignment,
    this.clipBehavior,
    this.constraints,
    this.imageSize,
    this.mediaRadius,
    this.statusTop,
    this.statusEnd,
    this.shadowOffset,
  });

  @override
  WBCardTheme merge(WBCardTheme? other) => other == null
      ? this
      : WBCardTheme(
          radius: other.radius ?? radius,
          padding: other.padding ?? padding,
          color: other.color ?? color,
          borderColor: other.borderColor ?? borderColor,
          borderWidth: other.borderWidth ?? borderWidth,
          shadowColor: other.shadowColor ?? shadowColor,
          elevation: other.elevation ?? elevation,
          style: other.style ?? style,
          margin: other.margin ?? margin,
          leadingSpacing: other.leadingSpacing ?? leadingSpacing,
          crossAxisAlignment: other.crossAxisAlignment ?? crossAxisAlignment,
          width: other.width ?? width,
          height: other.height ?? height,
          alignment: other.alignment ?? alignment,
          clipBehavior: other.clipBehavior ?? clipBehavior,
          constraints: other.constraints ?? constraints,
          imageSize: other.imageSize ?? imageSize,
          mediaRadius: other.mediaRadius ?? mediaRadius,
          statusTop: other.statusTop ?? statusTop,
          statusEnd: other.statusEnd ?? statusEnd,
          shadowOffset: other.shadowOffset ?? shadowOffset,
        );

  @override
  WBCardTheme copyWith({
    double? radius,
    EdgeInsetsGeometry? padding,
    Color? color,
    Color? borderColor,
    double? borderWidth,
    Color? shadowColor,
    double? elevation,
    WBCardStyle? style,
    EdgeInsetsGeometry? margin,
    double? leadingSpacing,
    CrossAxisAlignment? crossAxisAlignment,
    double? width,
    double? height,
    AlignmentGeometry? alignment,
    Clip? clipBehavior,
    BoxConstraints? constraints,
    double? imageSize,
    double? mediaRadius,
    double? statusTop,
    double? statusEnd,
    Offset? shadowOffset,
  }) => merge(
    WBCardTheme(
      radius: radius,
      padding: padding,
      color: color,
      borderColor: borderColor,
      borderWidth: borderWidth,
      shadowColor: shadowColor,
      elevation: elevation,
      style: style,
      margin: margin,
      leadingSpacing: leadingSpacing,
      crossAxisAlignment: crossAxisAlignment,
      width: width,
      height: height,
      alignment: alignment,
      clipBehavior: clipBehavior,
      constraints: constraints,
      imageSize: imageSize,
      mediaRadius: mediaRadius,
      statusTop: statusTop,
      statusEnd: statusEnd,
      shadowOffset: shadowOffset,
    ),
  );

  @override
  List<Object?> get values => [
    radius,
    padding,
    color,
    borderColor,
    borderWidth,
    shadowColor,
    elevation,
    style,
    margin,
    leadingSpacing,
    crossAxisAlignment,
    width,
    height,
    alignment,
    clipBehavior,
    constraints,
    imageSize,
    mediaRadius,
    statusTop,
    statusEnd,
    shadowOffset,
  ];
}
