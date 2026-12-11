import 'package:widgets_box/src/foundation/theme/wb_theme.dart';
import 'package:widgets_box/src/foundation/theme/wb_positioned_status_theme.dart';
import 'package:widgets_box/src/foundation/theme/wb_status_theme.dart';
import 'package:material_ui/material_ui.dart';

import 'package:widgets_box/src/foundation/extensions/context_extension.dart';

class WBPositionedStatus extends StatelessWidget {
  final Clip? clipBehavior;
  final double? top;
  final double? end;
  final double? height;
  final BorderRadiusGeometry? borderRadius;
  final Color? backgroundColor;
  final Color? textColor;
  final String text;
  final Widget child;
  final TextStyle? style;
  final EdgeInsetsGeometry? padding;

  const WBPositionedStatus({
    this.clipBehavior,
    this.top,
    this.end,
    super.key,
    this.height,
    this.borderRadius,
    this.backgroundColor,
    this.textColor,
    required this.text,
    required this.child,
    this.style,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    final config = WBTheme.of(context).component<WBPositionedStatusTheme>();
    final clipBehavior = this.clipBehavior ?? config?.clipBehavior ?? Clip.none;
    final top = this.top ?? config?.top;
    final end = this.end ?? config?.end ?? 0;
    final height =
        this.height ??
        config?.height ??
        WBTheme.of(context).component<WBStatusTheme>()?.height ??
        WBTheme.of(context).height ??
        26;
    final borderRadius = this.borderRadius ?? config?.borderRadius;
    final backgroundColor = this.backgroundColor ?? config?.backgroundColor;
    final textColor = this.textColor ?? config?.textColor;
    final style = config?.style?.merge(this.style) ?? this.style;
    final padding =
        this.padding ?? config?.padding ?? WBTheme.of(context).contentPadding;

    return Stack(
      clipBehavior: clipBehavior,
      alignment: AlignmentDirectional.topEnd,
      children: [
        child,
        PositionedDirectional(
          end: end,
          top: top,
          height: height,
          child: WBStatus(
            height: height,
            borderRadius: borderRadius,
            backgroundColor: backgroundColor,
            textColor: textColor,
            text: text,
            style: style,
            padding: padding,
          ),
        ),
      ],
    );
  }
}

class WBStatus extends StatelessWidget {
  final double? fillOpacity;
  final double? borderWidth;
  final double? dotSpacing;
  final double? dotSize;
  final double? iconSpacing;
  final double? iconSize;
  final double? height;
  final BorderRadiusGeometry? borderRadius;
  final Color? backgroundColor;
  final Color? textColor;
  final String text;
  final double? radius;
  final TextStyle? style;
  final EdgeInsetsGeometry? padding;

  /// Optional leading icon, tinted to match the label color.
  final IconData? icon;

  /// When true, renders as an outlined pill (transparent fill + colored
  /// border) instead of the filled/translucent default.
  final bool? outlined;

  /// Draws a border in this color IN ADDITION to the fill (some chips use a
  /// translucent fill plus a stronger same-hue border). Ignored when [outlined]
  /// is true (which draws its own border).
  final Color? borderColor;

  /// Shows a small filled dot (in [textColor]) before the label.
  final bool? leadingDot;

  const WBStatus({
    this.fillOpacity,
    this.borderWidth,
    this.dotSpacing,
    this.dotSize,
    this.iconSpacing,
    this.iconSize,
    super.key,
    required this.text,
    this.height,
    this.borderRadius,
    this.backgroundColor,
    this.textColor,
    this.radius,
    this.style,
    this.padding,
    this.icon,
    this.outlined,
    this.borderColor,
    this.leadingDot,
  });

  @override
  Widget build(BuildContext context) {
    final config = WBTheme.of(context).component<WBStatusTheme>();
    final fillOpacity = this.fillOpacity ?? config?.fillOpacity ?? 0.05;
    final borderWidth = this.borderWidth ?? config?.borderWidth ?? 1;
    final dotSpacing = this.dotSpacing ?? config?.dotSpacing ?? 6;
    final dotSize = this.dotSize ?? config?.dotSize ?? 6;
    final iconSpacing = this.iconSpacing ?? config?.iconSpacing ?? 4;
    final iconSize = this.iconSize ?? config?.iconSize ?? 14;
    final height =
        this.height ?? config?.height ?? WBTheme.of(context).height ?? 26;
    final borderRadius = this.borderRadius ?? config?.borderRadius;
    final backgroundColor = this.backgroundColor ?? config?.backgroundColor;
    final textColor = this.textColor ?? config?.textColor;
    final radius =
        this.radius ??
        config?.radius ??
        WBTheme.of(context).radius ??
        WBTheme.of(context).tokens.radiusOverride ??
        12;
    final style = config?.style?.merge(this.style) ?? this.style;
    final padding =
        this.padding ?? config?.padding ?? WBTheme.of(context).contentPadding;
    final outlined = this.outlined ?? config?.outlined ?? false;
    final borderColor = this.borderColor ?? config?.borderColor;
    final leadingDot = this.leadingDot ?? config?.leadingDot ?? false;

    final resolvedRadius =
        borderRadius ?? BorderRadius.all(Radius.circular(radius));
    final label = Text(
      text,
      overflow: TextOverflow.ellipsis,
      style:
          style?.copyWith(color: textColor) ??
          context.bodySmall?.copyWith(color: textColor),
    );

    return Container(
      height: height,
      padding:
          padding ?? const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: outlined
            ? Colors.transparent
            : (backgroundColor ?? textColor?.withValues(alpha: fillOpacity)),
        borderRadius: resolvedRadius,
        border: outlined
            ? Border.all(
                color: textColor ?? Theme.of(context).colorScheme.outline,
                width: borderWidth,
              )
            : (borderColor != null
                  ? Border.all(color: borderColor, width: borderWidth)
                  : null),
      ),
      alignment: Alignment.center,
      child: (icon == null && !leadingDot)
          ? label
          : Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (leadingDot)
                  Padding(
                    padding: EdgeInsetsDirectional.only(end: dotSpacing),
                    child: Container(
                      width: dotSize,
                      height: dotSize,
                      decoration: BoxDecoration(
                        color: textColor,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                if (icon != null) ...[
                  Icon(icon, size: iconSize, color: textColor),
                  SizedBox(width: iconSpacing),
                ],
                Flexible(child: label),
              ],
            ),
    );
  }
}
