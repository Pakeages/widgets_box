import 'package:material_ui/material_ui.dart';
import 'package:widgets_box/src/foundation/theme/wb_theme.dart';
import 'package:widgets_box/src/foundation/theme/wb_progress_theme.dart';

/// Progress presentation. Supply [child] for an asset, GIF or animation adapter.
class WBProgress extends StatelessWidget {
  final Widget? child;
  final Color? color;
  final Color? backgroundColor;
  final double? strokeWidth;
  final double? size;
  final EdgeInsetsGeometry? padding;
  const WBProgress({
    super.key,
    this.child,
    this.color,
    this.backgroundColor,
    this.strokeWidth,
    this.size,
    this.padding,
  });
  @override
  Widget build(BuildContext context) {
    final config = WBTheme.of(context).component<WBProgressTheme>();
    final color = this.color ?? config?.color;
    final size = this.size ?? config?.size;
    Widget indicator =
        child ??
        CircularProgressIndicator.adaptive(
          valueColor: color == null ? null : AlwaysStoppedAnimation(color),
          backgroundColor: backgroundColor ?? config?.backgroundColor,
          strokeWidth: strokeWidth ?? config?.strokeWidth,
        );
    if (size != null) {
      indicator = SizedBox.square(dimension: size, child: indicator);
    }
    return Center(
      child: Padding(
        padding: padding ?? config?.padding ?? EdgeInsets.zero,
        child: indicator,
      ),
    );
  }
}
