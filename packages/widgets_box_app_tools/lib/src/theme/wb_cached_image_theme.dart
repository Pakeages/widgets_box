import 'package:material_ui/material_ui.dart';
import 'package:widgets_box/widgets_box.dart';

/// Sparse presentation defaults. Null fields inherit from the enclosing scope.
@immutable
class WBCachedImageTheme extends WBComponentTheme<WBCachedImageTheme> {
  const WBCachedImageTheme({
    this.width,
    this.height,
    this.fit,
    this.borderRadius,
    this.color,
    this.blendMode,
    this.placeholder,
    this.errorWidget,
    this.fallback,
    this.memCacheWidth,
    this.memCacheHeight,
    this.fadeInDuration,
    this.fadeOutDuration,
    this.useOldImageOnUrlChange,
  });
  final double? width;
  final double? height;
  final BoxFit? fit;
  final BorderRadiusGeometry? borderRadius;
  final Color? color;
  final BlendMode? blendMode;
  final Widget? placeholder;
  final Widget? errorWidget;
  final Widget? fallback;
  final int? memCacheWidth;
  final int? memCacheHeight;
  final Duration? fadeInDuration;
  final Duration? fadeOutDuration;
  final bool? useOldImageOnUrlChange;

  @override
  WBCachedImageTheme merge(WBCachedImageTheme? other) => other == null
      ? this
      : WBCachedImageTheme(
          width: other.width ?? width,
          height: other.height ?? height,
          fit: other.fit ?? fit,
          borderRadius: other.borderRadius ?? borderRadius,
          color: other.color ?? color,
          blendMode: other.blendMode ?? blendMode,
          placeholder: other.placeholder ?? placeholder,
          errorWidget: other.errorWidget ?? errorWidget,
          fallback: other.fallback ?? fallback,
          memCacheWidth: other.memCacheWidth ?? memCacheWidth,
          memCacheHeight: other.memCacheHeight ?? memCacheHeight,
          fadeInDuration: other.fadeInDuration ?? fadeInDuration,
          fadeOutDuration: other.fadeOutDuration ?? fadeOutDuration,
          useOldImageOnUrlChange:
              other.useOldImageOnUrlChange ?? useOldImageOnUrlChange,
        );

  @override
  List<Object?> get values => [
    width,
    height,
    fit,
    borderRadius,
    color,
    blendMode,
    placeholder,
    errorWidget,
    fallback,
    memCacheWidth,
    memCacheHeight,
    fadeInDuration,
    fadeOutDuration,
    useOldImageOnUrlChange,
  ];
}
