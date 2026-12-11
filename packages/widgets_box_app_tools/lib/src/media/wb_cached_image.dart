import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:widgets_box/widgets_box.dart';

import '../theme/wb_cached_image_theme.dart';

import 'file_image_stub.dart'
    if (dart.library.io) 'file_image_io.dart'
    as local;

/// Cached raster network images, SVGs, assets and native local files.
/// SVG loading uses flutter_svg's cache; web never accesses a filesystem.
class WBCachedImage extends StatelessWidget {
  const WBCachedImage({
    super.key,
    required this.imageUrl,
    this.config,
    this.width,
    this.height,
    this.fit,
    this.borderRadius,
    this.color,
    this.blendMode,
    this.placeholder,
    this.errorWidget,
    this.fallback,
    this.httpHeaders = const {},
    this.memCacheWidth,
    this.memCacheHeight,
    this.fadeInDuration,
    this.fadeOutDuration,
    this.useOldImageOnUrlChange,
  });
  final WBCachedImageTheme? config;
  final String? imageUrl;
  final double? width, height;
  final BoxFit? fit;
  final BorderRadiusGeometry? borderRadius;
  final Color? color;
  final BlendMode? blendMode;
  final Widget? placeholder, errorWidget;
  final Widget? fallback;
  final Map<String, String> httpHeaders;
  final int? memCacheWidth, memCacheHeight;
  final Duration? fadeInDuration, fadeOutDuration;
  final bool? useOldImageOnUrlChange;

  Widget _resolve(WBCachedImageTheme settings) {
    final width = this.width ?? settings.width;
    final height = this.height ?? settings.height;
    final fit = this.fit ?? settings.fit ?? BoxFit.cover;
    final placeholder =
        this.placeholder ?? settings.placeholder ?? const SizedBox.shrink();
    final errorWidget =
        this.errorWidget ??
        settings.errorWidget ??
        const Icon(Icons.broken_image_outlined);
    final fallback = this.fallback ?? settings.fallback;
    final memCacheWidth = this.memCacheWidth ?? settings.memCacheWidth;
    final memCacheHeight = this.memCacheHeight ?? settings.memCacheHeight;
    final fadeInDuration =
        this.fadeInDuration ??
        settings.fadeInDuration ??
        const Duration(milliseconds: 250);
    final fadeOutDuration =
        this.fadeOutDuration ??
        settings.fadeOutDuration ??
        const Duration(milliseconds: 100);
    final useOldImageOnUrlChange =
        this.useOldImageOnUrlChange ?? settings.useOldImageOnUrlChange ?? true;
    final path = imageUrl?.trim();
    if (path == null || path.isEmpty) return fallback ?? errorWidget;
    final uri = Uri.tryParse(path);
    final network =
        uri != null && (uri.scheme == 'https' || uri.scheme == 'http');
    final svg = (uri?.path ?? path).toLowerCase().endsWith('.svg');
    final error = fallback ?? errorWidget;
    if (network && svg) {
      return SvgPicture.network(
        path,
        headers: httpHeaders,
        width: width,
        height: height,
        fit: fit,
        placeholderBuilder: (_) => placeholder,
        errorBuilder: (_, _, _) => error,
      );
    }
    if (network) {
      return CachedNetworkImage(
        imageUrl: path,
        width: width,
        height: height,
        fit: fit,
        httpHeaders: httpHeaders,
        memCacheWidth: memCacheWidth,
        memCacheHeight: memCacheHeight,
        fadeInDuration: fadeInDuration,
        fadeOutDuration: fadeOutDuration,
        useOldImageOnUrlChange: useOldImageOnUrlChange,
        placeholder: (_, _) => placeholder,
        errorWidget: (_, _, _) => error,
      );
    }
    if (path.startsWith('assets/') || path.startsWith('packages/')) {
      if (svg) {
        return SvgPicture.asset(
          path,
          width: width,
          height: height,
          fit: fit,
          placeholderBuilder: (_) => placeholder,
          errorBuilder: (_, _, _) => error,
        );
      }
      return Image.asset(
        path,
        width: width,
        height: height,
        fit: fit,
        cacheWidth: memCacheWidth,
        cacheHeight: memCacheHeight,
        errorBuilder: (_, _, _) => error,
      );
    }
    return local.fileImage(
      path,
      svg: svg,
      width: width,
      height: height,
      fit: fit,
      error: error,
    );
  }

  @override
  Widget build(BuildContext context) {
    final settings =
        (WBTheme.of(context).component<WBCachedImageTheme>() ??
                const WBCachedImageTheme())
            .merge(config);
    final width = this.width ?? settings.width;
    final height = this.height ?? settings.height;
    final borderRadius =
        this.borderRadius ?? settings.borderRadius ?? BorderRadius.zero;
    final color = this.color ?? settings.color;
    final blendMode = this.blendMode ?? settings.blendMode ?? BlendMode.srcATop;
    Widget image = _resolve(settings);
    if (color != null) {
      image = ColorFiltered(
        colorFilter: ColorFilter.mode(color, blendMode),
        child: image,
      );
    }
    return SizedBox(
      width: width,
      height: height,
      child: ClipRRect(borderRadius: borderRadius, child: image),
    );
  }
}
