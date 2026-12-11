import 'package:widgets_box/src/foundation/theme/wb_theme.dart';
import 'package:widgets_box/src/foundation/theme/wb_refresh_indicator_theme.dart';
import 'package:material_ui/material_ui.dart';

class WBRefreshIndicator extends StatelessWidget {
  final RefreshIndicatorTriggerMode? triggerMode;
  final double? strokeWidth;
  final double? edgeOffset;
  final double? displacement;

  /// The widget to display as the main content when the [RefreshIndicator] is not active.
  final Widget child;

  /// The callback function that is triggered when the user performs a pull-to-refresh action.
  /// This function should handle the logic for refreshing the data.
  final Future<void> Function() onRefresh;

  /// The color of the spinner. Defaults to the theme primary color so it stays
  /// visible on light backgrounds.
  final Color? color;

  /// The background disc color behind the spinner.
  final Color? backgroundColor;

  const WBRefreshIndicator({
    this.triggerMode,
    this.strokeWidth,
    this.edgeOffset,
    this.displacement,
    super.key,
    required this.child,
    required this.onRefresh,
    this.color,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    final config = WBTheme.of(context).component<WBRefreshIndicatorTheme>();
    final triggerMode =
        this.triggerMode ??
        config?.triggerMode ??
        RefreshIndicatorTriggerMode.onEdge;
    final strokeWidth = this.strokeWidth ?? config?.strokeWidth ?? 2;
    final edgeOffset = this.edgeOffset ?? config?.edgeOffset ?? 0;
    final displacement = this.displacement ?? config?.displacement ?? 40;
    final color = this.color ?? config?.color;
    final backgroundColor = this.backgroundColor ?? config?.backgroundColor;

    return RefreshIndicator(
      // Function called when the user performs the pull-to-refresh gesture.
      onRefresh: onRefresh,
      displacement: displacement,
      edgeOffset: edgeOffset,
      strokeWidth: strokeWidth,
      triggerMode: triggerMode,

      // The color of the refresh indicator (visible on light backgrounds).
      color: color ?? Theme.of(context).primaryColor,
      backgroundColor: backgroundColor,

      // The main content widget that will be displayed when not in the refreshing state.
      child: child,
    );
  }
}
