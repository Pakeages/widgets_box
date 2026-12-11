import 'package:widgets_box/src/foundation/theme/wb_theme.dart';
import 'package:widgets_box/src/foundation/theme/wb_image_theme.dart';
import 'package:material_ui/material_ui.dart';

/// Presentation only: hosts provide cached, file, SVG or other image sources.
class WBImage extends StatelessWidget {
  final ImageProvider? image;
  final Widget? child;
  final Widget? fallback;
  final Widget? placeholder;
  final double? width;
  final double? height;
  final double? radius;
  final BoxFit? fit;
  final String? semanticLabel;
  final Color? color;
  final BlendMode? colorBlendMode;
  final FilterQuality? filterQuality;
  const WBImage({
    super.key,
    this.image,
    this.child,
    this.fallback,
    this.placeholder,
    this.width,
    this.height,
    this.radius,
    this.fit,
    this.semanticLabel,
    this.color,
    this.colorBlendMode,
    this.filterQuality,
  }) : assert(image == null || child == null);
  @override
  Widget build(BuildContext context) {
    final config = WBTheme.of(context).component<WBImageTheme>();
    final fallback = this.fallback ?? config?.fallback;
    final placeholder = this.placeholder ?? config?.placeholder;
    final width = this.width ?? config?.width ?? WBTheme.of(context).width;
    final height = this.height ?? config?.height ?? WBTheme.of(context).height;
    final radius =
        this.radius ??
        config?.radius ??
        WBTheme.of(context).radius ??
        WBTheme.of(context).tokens.radiusOverride ??
        0;
    final fit = this.fit ?? config?.fit ?? BoxFit.cover;
    final color = this.color ?? config?.color;
    final colorBlendMode = this.colorBlendMode ?? config?.colorBlendMode;
    final filterQuality =
        this.filterQuality ?? config?.filterQuality ?? FilterQuality.medium;

    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: SizedBox(
        width: width,
        height: height,
        child:
            child ??
            (image == null
                ? fallback ?? const SizedBox.shrink()
                : Image(
                    image: image!,
                    width: width,
                    height: height,
                    fit: fit,
                    semanticLabel: semanticLabel,
                    color: color,
                    colorBlendMode: colorBlendMode,
                    filterQuality: filterQuality,
                    errorBuilder: (_, error, stack) =>
                        fallback ?? const SizedBox.shrink(),
                    frameBuilder: (_, child, frame, synchronous) =>
                        frame != null || synchronous
                        ? child
                        : placeholder ?? child,
                  )),
      ),
    );
  }
}
