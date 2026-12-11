import 'package:widgets_box/src/foundation/theme/wb_theme.dart';
import 'package:widgets_box/src/foundation/theme/overlays_input_state_themes.dart';
import 'package:material_ui/material_ui.dart';

/// A namespaced facade over `showModalBottomSheet`, folding the bottom-sheet
/// scaffold every app hand-rolls (rounded top, drag handle, optional
/// title/subtitle header, keyboard-aware padding) into one call.
///
/// ```dart
/// WBSheets.show(
///   context,
///   title: 'log_out'.tr(),
///   subtitle: 'log_out_body'.tr(),
///   builder: (context) => const LogoutActions(),
/// );
/// ```
abstract final class WBSheets {
  /// Presents [builder] in a themed modal bottom sheet and resolves with the
  /// value the sheet is popped with.
  ///
  /// The sheet sizes to its content by default and grows up to the full height
  /// when [isScrollControlled] is true. Title/subtitle are caller-provided (and
  /// therefore already localized); pass [showHandle] `false` to drop the drag
  /// indicator.
  static Future<T?> show<T>(
    BuildContext context, {
    required WidgetBuilder builder,
    String? title,
    String? subtitle,
    bool? showHandle,
    bool? isDismissible,
    bool? isScrollControlled,
    bool? useSafeArea,
    Color? backgroundColor,
    double? radius,
    EdgeInsetsGeometry? padding,
    WBSheetTheme? configuration,
    RouteSettings? routeSettings,
    Offset? anchorPoint,
  }) {
    final theme = Theme.of(context);
    final root = WBTheme.of(context);
    final config =
        (WBTheme.of(context).component<WBSheetTheme>() ?? const WBSheetTheme())
            .merge(configuration);
    final safeArea = useSafeArea ?? config.useSafeArea ?? true;
    return showModalBottomSheet<T>(
      context: context,
      isDismissible: isDismissible ?? config.isDismissible ?? true,
      isScrollControlled:
          isScrollControlled ?? config.isScrollControlled ?? true,
      useSafeArea: safeArea,
      useRootNavigator: config.useRootNavigator ?? false,
      enableDrag: config.enableDrag ?? true,
      requestFocus: config.requestFocus,
      barrierColor: config.barrierColor,
      elevation: config.elevation,
      constraints: config.constraints,
      clipBehavior: config.clipBehavior,
      scrollControlDisabledMaxHeightRatio:
          config.scrollControlDisabledMaxHeightRatio ?? 9 / 16,
      routeSettings: routeSettings,
      anchorPoint: anchorPoint,
      backgroundColor:
          backgroundColor ??
          config.backgroundColor ??
          theme.colorScheme.surface,
      shape:
          (radius == null ? config.shape : null) ??
          RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(
                radius ?? config.radius ?? root.radius ?? 20,
              ),
            ),
          ),
      builder: (context) {
        // Add the keyboard inset so fields inside the sheet stay visible.
        final bottomInset =
            MediaQuery.viewInsetsOf(context).bottom +
            (safeArea ? MediaQuery.viewPaddingOf(context).bottom : 0);
        return Padding(
          padding: EdgeInsets.only(bottom: bottomInset),
          child: Padding(
            padding:
                padding ??
                config.padding ??
                root.contentPadding ??
                const EdgeInsets.fromLTRB(16, 8, 16, 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (showHandle ?? config.showHandle ?? true)
                  config.handleBuilder?.call(context) ??
                      Center(
                        child: Container(
                          width: config.handleSize?.width ?? 40,
                          height: config.handleSize?.height ?? 4,
                          margin:
                              config.handleMargin ??
                              const EdgeInsets.only(bottom: 12, top: 4),
                          decoration: BoxDecoration(
                            color: config.handleColor ?? theme.dividerColor,
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                      ),
                if (title != null)
                  Text(
                    title,
                    textAlign: config.titleAlign ?? TextAlign.center,
                    style:
                        config.titleStyle ??
                        theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                if (subtitle != null) ...[
                  SizedBox(height: config.subtitleGap ?? 6),
                  Text(
                    subtitle,
                    textAlign: config.subtitleAlign ?? TextAlign.center,
                    style:
                        config.subtitleStyle ??
                        theme.textTheme.bodySmall?.copyWith(
                          color: theme.hintColor,
                        ),
                  ),
                ],
                if (title != null || subtitle != null)
                  SizedBox(height: config.headerGap ?? 16),
                Flexible(child: builder(context)),
              ],
            ),
          ),
        );
      },
    );
  }
}
