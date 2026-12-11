import 'package:widgets_box/src/foundation/theme/wb_theme.dart';
import 'package:widgets_box/src/foundation/theme/wb_page_dots_theme.dart';
import 'package:material_ui/material_ui.dart';

/// An animated page indicator — the row of dots (with a stretched active dot)
/// every app hand-rolls for onboarding and carousels.
class WBPageDots extends StatelessWidget {
  final Curve? curve;
  final int count;
  final int currentIndex;
  final Color? activeColor;
  final Color? color;
  final double? dotSize;
  final double? activeWidth;
  final double? spacing;
  final Duration? duration;

  const WBPageDots({
    this.curve,
    super.key,
    required this.count,
    required this.currentIndex,
    this.activeColor,
    this.color,
    this.dotSize,
    this.activeWidth,
    this.spacing,
    this.duration,
  });

  @override
  Widget build(BuildContext context) {
    final config = WBTheme.of(context).component<WBPageDotsTheme>();
    final curve = this.curve ?? config?.curve ?? Curves.easeOut;
    final activeColor = this.activeColor ?? config?.activeColor;
    final color = this.color ?? config?.color;
    final dotSize = this.dotSize ?? config?.dotSize ?? 8;
    final activeWidth = this.activeWidth ?? config?.activeWidth ?? 22;
    final spacing =
        this.spacing ??
        config?.spacing ??
        WBTheme.of(context).tokens.gapOverride ??
        6;
    final duration =
        this.duration ?? config?.duration ?? const Duration(milliseconds: 250);

    final theme = Theme.of(context);
    final active = activeColor ?? theme.colorScheme.primary;
    final inactive = color ?? theme.disabledColor.withValues(alpha: 0.4);

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(count, (i) {
        final selected = i == currentIndex;
        return AnimatedContainer(
          duration: MediaQuery.disableAnimationsOf(context)
              ? Duration.zero
              : duration,
          curve: curve,
          width: selected ? activeWidth : dotSize,
          height: dotSize,
          margin: EdgeInsetsDirectional.only(end: i == count - 1 ? 0 : spacing),
          decoration: BoxDecoration(
            color: selected ? active : inactive,
            borderRadius: BorderRadius.circular(dotSize),
          ),
        );
      }),
    );
  }
}
