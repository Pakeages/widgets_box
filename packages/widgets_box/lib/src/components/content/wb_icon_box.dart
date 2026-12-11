import 'package:widgets_box/src/foundation/theme/wb_theme.dart';
import 'package:widgets_box/src/foundation/theme/wb_icon_box_theme.dart';
import 'package:material_ui/material_ui.dart';

/// An icon centered in a rounded, tinted square — the "icon chip" every app
/// re-implements for list leadings, feature tiles and empty states.
///
/// Provide a Material [icon] or an arbitrary [child] (including an SVG adapter). The
/// background defaults to a faded tint of the icon [color]; the whole box is
/// tappable when [onTap] is given.
class WBIconBox extends StatelessWidget {
  final double? fillOpacity;
  final IconData? icon;
  final Widget? child;

  /// Outer box side length. Defaults to 40.
  final double? size;

  /// Glyph size. Defaults to `size * 0.5`.
  final double? iconSize;

  /// Foreground (icon) color. Defaults to the theme primary.
  final Color? color;

  /// Box background. Defaults to a 12% tint of [color].
  final Color? backgroundColor;

  final double? radius;
  final EdgeInsetsGeometry? padding;
  final VoidCallback? onTap;

  const WBIconBox({
    this.fillOpacity,
    super.key,
    this.icon,
    this.child,
    this.size,
    this.iconSize,
    this.color,
    this.backgroundColor,
    this.radius,
    this.padding,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final config = WBTheme.of(context).component<WBIconBoxTheme>();
    final fillOpacity = this.fillOpacity ?? config?.fillOpacity ?? 0.12;
    final size = this.size ?? config?.size ?? 40;
    final iconSize = this.iconSize ?? config?.iconSize;
    final color = this.color ?? config?.color;
    final backgroundColor = this.backgroundColor ?? config?.backgroundColor;
    final radius =
        this.radius ??
        config?.radius ??
        WBTheme.of(context).radius ??
        WBTheme.of(context).tokens.radiusOverride ??
        12;
    final padding =
        this.padding ?? config?.padding ?? WBTheme.of(context).contentPadding;

    final resolvedColor = color ?? Theme.of(context).colorScheme.primary;
    final glyphSize = iconSize ?? size * 0.5;

    Widget? glyph = child;
    glyph ??= icon != null
        ? Icon(icon, size: glyphSize, color: resolvedColor)
        : null;

    final box = Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      padding: padding,
      decoration: BoxDecoration(
        color: backgroundColor ?? resolvedColor.withValues(alpha: fillOpacity),
        borderRadius: BorderRadius.circular(radius),
      ),
      child: glyph,
    );

    if (onTap == null) return box;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(radius),
      child: box,
    );
  }
}
