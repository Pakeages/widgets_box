import 'package:material_ui/material_ui.dart';

import 'wb_component_theme.dart';
import '../../states/wb_view_state.dart';

/// Sparse presentation defaults for StateView.
class WBStateViewTheme extends WBComponentTheme<WBStateViewTheme> {
  const WBStateViewTheme({
    this.errorBuilder,
    this.refreshStatusBuilder,
    this.initialBuilder,
    this.loadingBuilder,
    this.emptyBuilder,
    this.progressColor,
    this.progressBackgroundColor,
    this.progressStrokeWidth,
    this.skeletonBaseColor,
    this.skeletonHighlightColor,
    this.refreshColor,
    this.refreshBackgroundColor,
    this.refreshDisplacement,
    this.refreshEdgeOffset,
    this.refreshErrorColor,
    this.refreshErrorStyle,
    this.refreshErrorPadding,
  });

  /// Builds presentation from the instance-owned message and retry action.
  final Widget Function(
    BuildContext context,
    String? message,
    VoidCallback? onRetry,
  )?
  errorBuilder;

  /// Replaces the refresh status slot while retaining the instance data child.
  final Widget Function(
    BuildContext context,
    WBRefreshState status,
    String? error,
  )?
  refreshStatusBuilder;
  final WidgetBuilder? initialBuilder;
  final WidgetBuilder? loadingBuilder;
  final WidgetBuilder? emptyBuilder;
  final Color? progressColor;
  final Color? progressBackgroundColor;
  final double? progressStrokeWidth;
  final Color? skeletonBaseColor;
  final Color? skeletonHighlightColor;
  final Color? refreshColor;
  final Color? refreshBackgroundColor;
  final double? refreshDisplacement;
  final double? refreshEdgeOffset;
  final Color? refreshErrorColor;
  final TextStyle? refreshErrorStyle;
  final EdgeInsetsGeometry? refreshErrorPadding;
  @override
  WBStateViewTheme merge(WBStateViewTheme? other) => WBStateViewTheme(
    errorBuilder: other?.errorBuilder ?? errorBuilder,
    refreshStatusBuilder: other?.refreshStatusBuilder ?? refreshStatusBuilder,
    initialBuilder: other?.initialBuilder ?? initialBuilder,
    loadingBuilder: other?.loadingBuilder ?? loadingBuilder,
    emptyBuilder: other?.emptyBuilder ?? emptyBuilder,
    progressColor: other?.progressColor ?? progressColor,
    progressBackgroundColor:
        other?.progressBackgroundColor ?? progressBackgroundColor,
    progressStrokeWidth: other?.progressStrokeWidth ?? progressStrokeWidth,
    skeletonBaseColor: other?.skeletonBaseColor ?? skeletonBaseColor,
    skeletonHighlightColor:
        other?.skeletonHighlightColor ?? skeletonHighlightColor,
    refreshColor: other?.refreshColor ?? refreshColor,
    refreshBackgroundColor:
        other?.refreshBackgroundColor ?? refreshBackgroundColor,
    refreshDisplacement: other?.refreshDisplacement ?? refreshDisplacement,
    refreshEdgeOffset: other?.refreshEdgeOffset ?? refreshEdgeOffset,
    refreshErrorColor: other?.refreshErrorColor ?? refreshErrorColor,
    refreshErrorStyle:
        refreshErrorStyle?.merge(other?.refreshErrorStyle) ??
        other?.refreshErrorStyle,
    refreshErrorPadding: other?.refreshErrorPadding ?? refreshErrorPadding,
  );
  @override
  List<Object?> get values => [
    errorBuilder,
    refreshStatusBuilder,
    initialBuilder,
    loadingBuilder,
    emptyBuilder,
    progressColor,
    progressBackgroundColor,
    progressStrokeWidth,
    skeletonBaseColor,
    skeletonHighlightColor,
    refreshColor,
    refreshBackgroundColor,
    refreshDisplacement,
    refreshEdgeOffset,
    refreshErrorColor,
    refreshErrorStyle,
    refreshErrorPadding,
  ];
}
