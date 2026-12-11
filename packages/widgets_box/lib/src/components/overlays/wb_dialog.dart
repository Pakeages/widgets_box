import 'package:widgets_box/src/foundation/theme/wb_theme.dart';
import 'package:widgets_box/src/foundation/theme/overlays_input_state_themes.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgets_box/src/foundation/localization/wb_localizations.dart';

/// A namespaced facade over the platform-aware dialogs every app hand-rolls —
/// a Cupertino alert on iOS/macOS and a Material dialog everywhere else — with
/// localized default button labels (via WBLocalizations).
abstract final class WBDialogs {
  static bool _isApple(BuildContext context) {
    final platform = Theme.of(context).platform;
    return platform == TargetPlatform.iOS || platform == TargetPlatform.macOS;
  }

  /// Asks the user to confirm an action and resolves to `true` when they accept.
  ///
  /// Set [isDestructive] to style the confirm action as dangerous. Labels
  /// default to the localized `confirm` / `close` strings; override per call.
  static Future<bool> confirm(
    BuildContext context, {
    required String title,
    String? message,
    String? confirmLabel,
    String? cancelLabel,
    bool isDestructive = false,
    bool? barrierDismissible,
    WBDialogTheme? configuration,
    RouteSettings? routeSettings,
    Offset? anchorPoint,
  }) async {
    final config =
        (WBTheme.of(context).component<WBDialogTheme>() ??
                const WBDialogTheme())
            .merge(configuration);
    final confirmText = confirmLabel ?? WBLocalizations.of(context).confirm;
    final cancelText = cancelLabel ?? WBLocalizations.of(context).close;
    final result = await showDialog<bool>(
      context: context,
      barrierDismissible:
          barrierDismissible ?? config.barrierDismissible ?? true,
      useRootNavigator: config.useRootNavigator ?? true,
      useSafeArea: config.useSafeArea ?? true,
      barrierColor: config.barrierColor,
      requestFocus: config.requestFocus,
      routeSettings: routeSettings,
      anchorPoint: anchorPoint,
      builder: (context) {
        Widget buildDialog(BuildContext context) {
          final content = message == null
              ? null
              : Text(message, style: config.contentStyle);
          if (_isApple(context)) {
            return CupertinoAlertDialog(
              title: Text(title, style: config.titleStyle),
              content: content,
              actions: [
                CupertinoDialogAction(
                  onPressed: () => Navigator.of(context).pop(false),
                  child: Text(
                    cancelText,
                    style:
                        config.actionStyle?.copyWith(
                          color: config.cancelColor,
                        ) ??
                        (config.cancelColor == null
                            ? null
                            : TextStyle(color: config.cancelColor)),
                  ),
                ),
                CupertinoDialogAction(
                  isDestructiveAction: isDestructive,
                  isDefaultAction: !isDestructive,
                  onPressed: () => Navigator.of(context).pop(true),
                  child: Text(
                    confirmText,
                    style:
                        config.actionStyle?.copyWith(
                          color: isDestructive
                              ? config.destructiveColor
                              : config.confirmColor,
                        ) ??
                        ((isDestructive
                                    ? config.destructiveColor
                                    : config.confirmColor) ==
                                null
                            ? null
                            : TextStyle(
                                color: isDestructive
                                    ? config.destructiveColor
                                    : config.confirmColor,
                              )),
                  ),
                ),
              ],
            );
          }
          final scheme = Theme.of(context).colorScheme;
          return _materialDialog(
            config,
            title: Text(title, style: config.titleStyle),
            content: content,
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(false),
                child: Text(
                  cancelText,
                  style:
                      config.actionStyle?.copyWith(color: config.cancelColor) ??
                      (config.cancelColor == null
                          ? null
                          : TextStyle(color: config.cancelColor)),
                ),
              ),
              TextButton(
                style: TextButton.styleFrom(
                  foregroundColor: isDestructive
                      ? config.destructiveColor ?? scheme.error
                      : config.confirmColor ?? scheme.primary,
                ),
                onPressed: () => Navigator.of(context).pop(true),
                child: Text(
                  confirmText,
                  style: config.actionStyle?.copyWith(
                    color: isDestructive
                        ? config.destructiveColor
                        : config.confirmColor,
                  ),
                ),
              ),
            ],
          );
        }

        final dialog = buildDialog(context);
        return config.dialogBuilder?.call(context, dialog) ?? dialog;
      },
    );
    return result ?? false;
  }

  static AlertDialog _materialDialog(
    WBDialogTheme config, {
    required Widget title,
    Widget? content,
    required List<Widget> actions,
  }) {
    return AlertDialog(
      backgroundColor: config.backgroundColor,
      surfaceTintColor: config.surfaceTintColor,
      elevation: config.elevation,
      shape: config.shape,
      clipBehavior: config.clipBehavior ?? Clip.none,
      constraints: config.constraints,
      insetPadding: config.insetPadding,
      titlePadding: config.titlePadding,
      contentPadding:
          config.contentPadding ?? const EdgeInsets.fromLTRB(24, 20, 24, 24),
      actionsPadding: config.actionsPadding,
      alignment: config.alignment,
      scrollable: config.scrollable ?? false,
      title: title,
      content: content,
      actions: actions,
    );
  }

  /// Shows a single-action informational alert.
  static Future<void> alert(
    BuildContext context, {
    required String title,
    String? message,
    String? buttonLabel,
    WBDialogTheme? configuration,
    bool? barrierDismissible,
    RouteSettings? routeSettings,
    Offset? anchorPoint,
  }) {
    final config =
        (WBTheme.of(context).component<WBDialogTheme>() ??
                const WBDialogTheme())
            .merge(configuration);
    final okText = buttonLabel ?? WBLocalizations.of(context).ok;
    return showDialog<void>(
      context: context,
      barrierDismissible:
          barrierDismissible ?? config.barrierDismissible ?? true,
      useRootNavigator: config.useRootNavigator ?? true,
      useSafeArea: config.useSafeArea ?? true,
      barrierColor: config.barrierColor,
      requestFocus: config.requestFocus,
      routeSettings: routeSettings,
      anchorPoint: anchorPoint,
      builder: (context) {
        Widget buildDialog(BuildContext context) {
          final content = message == null
              ? null
              : Text(message, style: config.contentStyle);
          if (_isApple(context)) {
            return CupertinoAlertDialog(
              title: Text(title, style: config.titleStyle),
              content: content,
              actions: [
                CupertinoDialogAction(
                  isDefaultAction: true,
                  onPressed: () => Navigator.of(context).pop(),
                  child: Text(okText, style: config.actionStyle),
                ),
              ],
            );
          }
          return _materialDialog(
            config,
            title: Text(title, style: config.titleStyle),
            content: content,
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text(okText, style: config.actionStyle),
              ),
            ],
          );
        }

        final dialog = buildDialog(context);
        return config.dialogBuilder?.call(context, dialog) ?? dialog;
      },
    );
  }
}
