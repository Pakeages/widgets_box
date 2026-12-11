import 'package:widgets_box/src/foundation/theme/wb_horizontal_list_theme.dart';
import 'package:widgets_box/src/foundation/theme/wb_theme.dart';
import 'package:material_ui/material_ui.dart';

/// A fixed-height horizontal list with a built-in empty state — the
/// `HorizontalListWidget` every app re-implements for carousels and chip rows.
class WBHorizontalList<T> extends StatelessWidget {
  final double? height;
  final TextStyle? emptyStyle;
  final double? spacing;
  final List<T> items;
  final Widget Function(BuildContext context, T item, int index) itemBuilder;
  final EdgeInsetsGeometry? padding;
  final Widget? separator;
  final Widget? emptyWidget;
  final String? emptyText;
  final ScrollController? controller;
  final ScrollPhysics? physics;

  const WBHorizontalList({
    this.height,
    this.emptyStyle,
    this.spacing,
    super.key,
    required this.items,
    required this.itemBuilder,
    this.padding,
    this.separator,
    this.emptyWidget,
    this.emptyText,
    this.controller,
    this.physics,
  });

  @override
  Widget build(BuildContext context) {
    final config = WBTheme.of(context).component<WBHorizontalListTheme>();
    final physics = this.physics ?? config?.physics;
    final padding =
        this.padding ?? config?.padding ?? WBTheme.of(context).contentPadding;
    final height =
        this.height ?? config?.height ?? WBTheme.of(context).height ?? 120;
    final emptyStyle =
        config?.emptyStyle?.merge(this.emptyStyle) ?? this.emptyStyle;
    final spacing =
        this.spacing ??
        config?.spacing ??
        WBTheme.of(context).tokens.gapOverride ??
        12;
    if (items.isEmpty) {
      final empty =
          emptyWidget ??
          (emptyText == null
              ? const SizedBox.shrink()
              : Center(
                  child: Text(
                    emptyText!,
                    style:
                        emptyStyle ??
                        Theme.of(context).textTheme.bodySmall
                            ?.copyWith(color: Theme.of(context).hintColor),
                  ),
                ));
      return SizedBox(height: height, child: empty);
    }
    return SizedBox(
      height: height,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        controller: controller,
        physics: physics,
        padding: padding,
        itemCount: items.length,
        separatorBuilder: (_, _) => separator ?? SizedBox(width: spacing),
        itemBuilder: (context, i) => itemBuilder(context, items[i], i),
      ),
    );
  }
}
