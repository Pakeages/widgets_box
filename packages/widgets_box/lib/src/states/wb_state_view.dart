import '../foundation/theme/overlays_input_state_themes.dart';

import 'package:material_ui/material_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../foundation/localization/wb_localizations.dart';
import '../foundation/theme/wb_theme.dart';
import '../components/feedback/wb_empty_state.dart';
import '../components/feedback/wb_error_state.dart';
import 'wb_view_state.dart';

/// With [child], the data builder must return a vertical Scrollable with
/// AlwaysScrollableScrollPhysics. This widget never adds a competing scroll view.
enum WBRefreshScrollOwnership { child }

class WBStateView<T> extends StatelessWidget {
  const WBStateView({
    super.key,
    required this.state,
    required this.builder,
    this.loadingBuilder,
    this.skeletonWidget,
    this.emptyBuilder,
    this.errorBuilder,
    this.refreshStatusBuilder,
    this.onRetry,
    this.onRefresh,
    this.refreshScrollOwnership,
    this.configuration,
  }) : assert(onRefresh == null || refreshScrollOwnership != null);
  final WBStateViewTheme? configuration;
  final WBViewState<T> state;
  final Widget Function(BuildContext context, T data) builder;
  final WidgetBuilder? loadingBuilder;

  /// A safe sample presentation subtree. Never pass private/live data or image
  /// requests that require unavailable data; this widget is skeletonized only.
  final Widget? skeletonWidget;
  final WidgetBuilder? emptyBuilder;
  final Widget Function(
    BuildContext context,
    String? message,
    VoidCallback? onRetry,
  )?
  errorBuilder;

  /// Replaces the inline status slot while retaining the existing data child.
  final Widget Function(
    BuildContext context,
    WBRefreshState status,
    String? error,
  )?
  refreshStatusBuilder;
  final VoidCallback? onRetry;
  final Future<void> Function()? onRefresh;
  final WBRefreshScrollOwnership? refreshScrollOwnership;

  @override
  Widget build(BuildContext context) {
    final config =
        (WBTheme.of(context).component<WBStateViewTheme>() ??
                const WBStateViewTheme())
            .merge(configuration);
    switch (state.kind) {
      case WBViewStateKind.initial:
        return config.initialBuilder?.call(context) ?? const SizedBox.shrink();
      case WBViewStateKind.loading:
        return ExcludeFocus(
          child: ExcludeSemantics(
            child: IgnorePointer(
              child:
                  loadingBuilder?.call(context) ??
                  config.loadingBuilder?.call(context) ??
                  (skeletonWidget == null
                      ? Center(
                          child: CircularProgressIndicator(
                            color: config.progressColor,
                            backgroundColor: config.progressBackgroundColor,
                            strokeWidth: config.progressStrokeWidth ?? 4,
                          ),
                        )
                      : Skeletonizer(
                          effect: MediaQuery.disableAnimationsOf(context)
                              ? SolidColorEffect(
                                  color:
                                      config.skeletonBaseColor ??
                                      Theme.of(context)
                                          .colorScheme
                                          .surfaceContainerHighest,
                                )
                              : ShimmerEffect(
                                  baseColor:
                                      config.skeletonBaseColor ??
                                      Theme.of(context)
                                          .colorScheme
                                          .surfaceContainerHighest,
                                  highlightColor:
                                      config.skeletonHighlightColor ??
                                      Theme.of(context)
                                          .colorScheme
                                          .surfaceContainerLow,
                                ),
                          child: skeletonWidget!,
                        )),
            ),
          ),
        );
      case WBViewStateKind.empty:
        return emptyBuilder?.call(context) ??
            config.emptyBuilder?.call(context) ??
            WBEmptyState(onRetry: onRetry);
      case WBViewStateKind.error:
        return errorBuilder?.call(context, state.message, onRetry) ??
            config.errorBuilder?.call(context, state.message, onRetry) ??
            WBErrorState(message: state.message, onRetry: onRetry);
      case WBViewStateKind.data:
        return _dataView(context);
    }
  }

  Widget _dataView(BuildContext context) {
    final config =
        (WBTheme.of(context).component<WBStateViewTheme>() ??
                const WBStateViewTheme())
            .merge(configuration);
    final data = builder(context, state.data as T);
    final child = onRefresh == null
        ? data
        : RefreshIndicator(
            onRefresh: onRefresh!,
            color: config.refreshColor,
            backgroundColor: config.refreshBackgroundColor,
            displacement: config.refreshDisplacement ?? 40,
            edgeOffset: config.refreshEdgeOffset ?? 0,
            child: data,
          );
    final status = state.refresh == WBRefreshState.idle
        ? null
        : refreshStatusBuilder?.call(
                context,
                state.refresh,
                state.refreshError,
              ) ??
              config.refreshStatusBuilder?.call(
                context,
                state.refresh,
                state.refreshError,
              ) ??
              (state.refresh == WBRefreshState.refreshing
                  ? LinearProgressIndicator(
                      color: config.progressColor,
                      backgroundColor: config.progressBackgroundColor,
                    )
                  : Semantics(
                      liveRegion: true,
                      child: Material(
                        color:
                            config.refreshErrorColor ??
                            Theme.of(context).colorScheme.errorContainer,
                        child: Padding(
                          padding:
                              config.refreshErrorPadding ??
                              WBTheme.of(context).tokens.controlPadding,
                          child: Text(
                            state.refreshError ??
                                WBLocalizations.of(context).errorTitle,
                            style:
                                config.refreshErrorStyle ??
                                Theme.of(context).textTheme.bodyMedium
                                    ?.copyWith(
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onErrorContainer,
                                    ),
                          ),
                        ),
                      ),
                    ));
    return LayoutBuilder(
      builder: (context, constraints) => Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ?status,
          if (constraints.hasBoundedHeight)
            Flexible(
              fit: FlexFit.loose,
              child: KeyedSubtree(
                key: const ValueKey('wb-state-data'),
                child: child,
              ),
            )
          else
            KeyedSubtree(key: const ValueKey('wb-state-data'), child: child),
        ],
      ),
    );
  }
}
