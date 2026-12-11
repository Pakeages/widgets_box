import 'package:widgets_box/src/foundation/theme/wb_sliver_list_theme.dart';
import 'package:widgets_box/src/foundation/theme/wb_theme.dart';
import 'package:material_ui/material_ui.dart';

/// A lazy sliver list with a built-in empty state — the `VerticalSliverListWidget`
/// every app re-implements. Returns a **sliver**, so place it directly in a
/// `CustomScrollView`'s `slivers` (compose a header/app-bar sliver alongside it).
class WBSliverList<T> extends StatelessWidget {
  final TextStyle? emptyStyle;
  final EdgeInsetsGeometry? emptyPadding;
  final double? spacing;
  final List<T> items;
  final Widget Function(BuildContext context, T item, int index) itemBuilder;
  final Widget? separator;
  final Widget? emptyWidget;
  final String? emptyText;

  const WBSliverList({
    this.emptyStyle,
    this.emptyPadding,
    this.spacing,
    super.key,
    required this.items,
    required this.itemBuilder,
    this.separator,
    this.emptyWidget,
    this.emptyText,
  });

  @override
  Widget build(BuildContext context) {
    final config = WBTheme.of(context).component<WBSliverListTheme>();
    final emptyStyle =
        config?.emptyStyle?.merge(this.emptyStyle) ?? this.emptyStyle;
    final emptyPadding =
        this.emptyPadding ?? config?.emptyPadding ?? const EdgeInsets.all(24);
    final spacing = this.spacing ?? config?.spacing;
    if (items.isEmpty) {
      final empty =
          emptyWidget ??
          (emptyText == null
              ? const SizedBox.shrink()
              : Padding(
                  padding: emptyPadding,
                  child: Center(
                    child: Text(
                      emptyText!,
                      style:
                          emptyStyle ??
                          Theme.of(context).textTheme.bodySmall
                              ?.copyWith(color: Theme.of(context).hintColor),
                    ),
                  ),
                ));
      return SliverToBoxAdapter(child: empty);
    }

    if (separator != null || spacing != null) {
      return SliverList.separated(
        itemCount: items.length,
        separatorBuilder: (_, _) => separator ?? SizedBox(height: spacing),
        itemBuilder: (context, i) => itemBuilder(context, items[i], i),
      );
    }
    return SliverList.builder(
      itemCount: items.length,
      itemBuilder: (context, i) => itemBuilder(context, items[i], i),
    );
  }
}
