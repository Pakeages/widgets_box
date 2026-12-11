import 'package:widgets_box/src/foundation/theme/wb_theme.dart';
import 'package:widgets_box/src/foundation/theme/wb_tag_theme.dart';
import 'package:material_ui/material_ui.dart';

class WBTag extends StatelessWidget {
  final double? radius;
  final EdgeInsetsGeometry? padding;
  final String? text;
  final Widget? child;
  final TextStyle? style;
  final Color? backgroundColor;
  final Color? textColor;

  const WBTag({
    this.radius,
    this.padding,
    super.key,
    this.text,
    this.style,
    this.backgroundColor,
    this.textColor,
    this.child,
  }) : assert(text != null || child != null);

  @override
  Widget build(BuildContext context) {
    final config = WBTheme.of(context).component<WBTagTheme>();
    final radius =
        this.radius ??
        config?.radius ??
        WBTheme.of(context).radius ??
        WBTheme.of(context).tokens.radiusOverride ??
        30;
    final padding =
        this.padding ??
        config?.padding ??
        const EdgeInsets.symmetric(horizontal: 8, vertical: 4);
    final style = config?.style?.merge(this.style) ?? this.style;
    final backgroundColor = this.backgroundColor ?? config?.backgroundColor;
    final textColor = this.textColor ?? config?.textColor;

    return Ink(
      padding: padding,
      decoration: BoxDecoration(
        color: backgroundColor ?? Theme.of(context).scaffoldBackgroundColor,
        borderRadius: BorderRadius.circular(radius),
      ),
      child:
          child ??
          Text(
            text!,
            style:
                style ??
                Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: textColor ?? Theme.of(context).primaryColor,
                ),
          ),
    );
  }
}
