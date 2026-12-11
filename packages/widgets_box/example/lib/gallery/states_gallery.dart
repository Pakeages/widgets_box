import 'package:material_ui/material_ui.dart';
import 'package:widgets_box/widgets_box.dart';

import 'gallery_strings.dart';

class StatesGallery extends StatefulWidget {
  final GalleryStrings strings;
  const StatesGallery({super.key, required this.strings});
  @override
  State<StatesGallery> createState() => _StatesGalleryState();
}

class _StatesGalleryState extends State<StatesGallery> {
  late int _state = int.tryParse(Uri.base.queryParameters['state'] ?? '') ?? 3;
  WBViewState<List<int>> get _viewState => switch (_state) {
    0 => const WBViewState.loading(),
    1 => const WBViewState.empty(),
    2 => WBViewState.error(widget.strings.errorMessage),
    4 => WBViewState.data(
      const [1, 2],
      refresh: WBRefreshState.failed,
      refreshError: widget.strings.refreshMessage,
    ),
    _ => const WBViewState.data([1, 2]),
  };
  @override
  Widget build(BuildContext context) {
    final s = widget.strings;
    return WBCard(
      style: WBCardStyle.bordered,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(s.states, style: Theme.of(context).textTheme.titleMedium),
          const WBGap.sm(),
          Text(s.stateHint),
          const WBGap.lg(),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final (index, label) in [
                s.loading,
                s.empty,
                s.error,
                s.data,
                s.refresh,
              ].indexed)
                WBButton(
                  label: label,
                  variant: _state == index
                      ? WBButtonVariant.primary
                      : WBButtonVariant.tertiary,
                  onPressed: () => setState(() => _state = index),
                ),
            ],
          ),
          const WBGap.lg(),
          SizedBox(
            height: 320,
            child: WBStateView<List<int>>(
              state: _viewState,
              skeletonWidget: Column(
                children: [
                  WBListRow(title: s.item, subtitle: s.itemHint),
                  WBListRow(title: s.item, subtitle: s.itemHint),
                ],
              ),
              onRetry: () => setState(() => _state = 3),
              builder: (context, data) => ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                children: [
                  for (final _ in data)
                    WBListRow(title: s.item, subtitle: s.itemHint),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
