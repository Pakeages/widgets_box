import '../../../foundation/theme/wb_toast_theme.dart';

import 'package:flutter/widgets.dart';

import 'wb_toast_host.dart';
export 'wb_toast_host.dart';

export '../../../foundation/theme/wb_toast_types.dart';

/// Toast commands are scoped to the nearest host, never a global context.
abstract final class WBToast {
  static void success(
    BuildContext context,
    String message, {
    Duration? duration,
    WBToastTheme? config,
  }) => show(
    context,
    message,
    kind: WBToastKind.success,
    duration: duration,
    config: config,
  );
  static void error(
    BuildContext context,
    String message, {
    Duration? duration,
    WBToastTheme? config,
  }) => show(
    context,
    message,
    kind: WBToastKind.error,
    duration: duration,
    config: config,
  );
  static void info(
    BuildContext context,
    String message, {
    Duration? duration,
    WBToastTheme? config,
  }) => show(context, message, duration: duration, config: config);
  static void show(
    BuildContext context,
    String message, {
    WBToastKind kind = WBToastKind.info,
    Duration? duration,
    WBToastTheme? config,
    WBToastPosition? position,
    Widget? child,
  }) => WBToastHost.show(
    context,
    message,
    kind: kind,
    duration: duration,
    config: config,
    position: position,
    child: child,
  );
  static void dismiss(BuildContext context) => WBToastHost.dismiss(context);
}
