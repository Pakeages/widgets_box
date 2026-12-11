import 'package:material_ui/material_ui.dart';

import 'wb_component_theme.dart';

/// Sparse presentation defaults for [WBImage]. Null fields inherit.
@immutable
class WBImageTheme extends WBComponentTheme<WBImageTheme> {
  /// Used when no image is supplied or decoding fails.
  final Widget? fallback;

  /// Shown until the first image frame becomes available.
  final Widget? placeholder;
  final double? width;
  final double? height;
  final double? radius;
  final BoxFit? fit;
  final Color? color;
  final BlendMode? colorBlendMode;
  final FilterQuality? filterQuality;
  const WBImageTheme({
    this.fallback,
    this.placeholder,
    this.width,
    this.height,
    this.radius,
    this.fit,
    this.color,
    this.colorBlendMode,
    this.filterQuality,
  });
  @override
  WBImageTheme merge(WBImageTheme? other) => other == null
      ? this
      : WBImageTheme(
          fallback: other.fallback ?? fallback,
          placeholder: other.placeholder ?? placeholder,
          width: other.width ?? width,
          height: other.height ?? height,
          radius: other.radius ?? radius,
          fit: other.fit ?? fit,
          color: other.color ?? color,
          colorBlendMode: other.colorBlendMode ?? colorBlendMode,
          filterQuality: other.filterQuality ?? filterQuality,
        );
  @override
  WBImageTheme copyWith({
    Widget? fallback,
    Widget? placeholder,
    double? width,
    double? height,
    double? radius,
    BoxFit? fit,
    Color? color,
    BlendMode? colorBlendMode,
    FilterQuality? filterQuality,
  }) => merge(
    WBImageTheme(
      fallback: fallback,
      placeholder: placeholder,
      width: width,
      height: height,
      radius: radius,
      fit: fit,
      color: color,
      colorBlendMode: colorBlendMode,
      filterQuality: filterQuality,
    ),
  );
  @override
  List<Object?> get values => [
    fallback,
    placeholder,
    width,
    height,
    radius,
    fit,
    color,
    colorBlendMode,
    filterQuality,
  ];
}
