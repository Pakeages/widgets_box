import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:widgets_box/src/foundation/theme/wb_theme.dart';

/// Place below MaterialApp and above pages. Owns timers and visible toast state.
class WBToastHost extends StatefulWidget {
  final Widget child;
  final WBToastTheme? config;
  final AnimatedSwitcherTransitionBuilder? transitionBuilder;
  const WBToastHost({
    super.key,
    required this.child,
    this.config,
    this.transitionBuilder,
  });

  static _WBToastHostState _of(BuildContext context) {
    final state = context.findAncestorStateOfType<_WBToastHostState>();
    if (state == null) {
      throw FlutterError(
        'Wrap the page in WBToastHost before showing a toast.',
      );
    }
    return state;
  }

  static void show(
    BuildContext context,
    String message, {
    WBToastKind kind = WBToastKind.info,
    Duration? duration,
    WBToastTheme? config,
    WBToastPosition? position,
    Widget? child,
  }) {
    final data = WBTheme.of(context);
    final host = _of(context);
    final resolved = (data.toasts ?? const WBToastTheme())
        .merge(host.widget.config)
        .merge(WBToastTheme(transitionBuilder: host.widget.transitionBuilder))
        .merge(config);
    _of(context).show(
      message,
      kind,
      duration ?? resolved.duration ?? const Duration(seconds: 3),
      position ?? resolved.position ?? WBToastPosition.bottom,
      child,
      data.copyWith(toasts: resolved),
    );
  }

  static void dismiss(BuildContext context) => _of(context).dismiss();
  @override
  State<WBToastHost> createState() => _WBToastHostState();
}

class _WBToastHostState extends State<WBToastHost> {
  Timer? _timer;
  String? _message;
  WBToastKind _kind = WBToastKind.info;
  WBToastPosition _position = WBToastPosition.bottom;
  Widget? _child;
  int _revision = 0;
  WBThemeData? _shownConfig;
  void show(
    String message,
    WBToastKind kind,
    Duration duration,
    WBToastPosition position,
    Widget? child,
    WBThemeData config,
  ) {
    if (duration.isNegative) throw ArgumentError.value(duration, 'duration');
    _timer?.cancel();
    setState(() {
      _message = message;
      _shownConfig = config;
      _kind = kind;
      _position = position;
      _child = child;
      _revision++;
    });
    _timer = Timer(duration, dismiss);
  }

  void dismiss() {
    _timer?.cancel();
    _timer = null;
    if (mounted) setState(() => _message = null);
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final config = _shownConfig ?? WBTheme.of(context);
    final colors = theme.colorScheme;
    final background = switch (_kind) {
      WBToastKind.error => config.toasts?.errorColor ?? colors.errorContainer,
      WBToastKind.success =>
        config.toasts?.successColor ?? colors.primaryContainer,
      WBToastKind.info => config.toasts?.infoColor ?? colors.inverseSurface,
    };
    final foreground = switch (_kind) {
      WBToastKind.error =>
        config.toasts?.errorForegroundColor ?? colors.onErrorContainer,
      WBToastKind.success =>
        config.toasts?.successForegroundColor ?? colors.onPrimaryContainer,
      WBToastKind.info =>
        config.toasts?.infoForegroundColor ?? colors.onInverseSurface,
    };
    return Stack(
      fit: StackFit.passthrough,
      children: [
        widget.child,
        if (_message != null)
          Positioned.fill(
            child: IgnorePointer(
              child: SafeArea(
                child: Padding(
                  padding: config.toasts?.margin ?? config.tokens.cardPadding,
                  child: Align(
                    alignment: switch (_position) {
                      WBToastPosition.top => Alignment.topCenter,
                      WBToastPosition.center => Alignment.center,
                      WBToastPosition.bottom => Alignment.bottomCenter,
                    },
                    child: Semantics(
                      liveRegion: true,
                      child: AnimatedSwitcher(
                        duration: MediaQuery.disableAnimationsOf(context)
                            ? Duration.zero
                            : config.toasts?.animationDuration ??
                                  const Duration(milliseconds: 150),
                        transitionBuilder:
                            config.toasts?.transitionBuilder ??
                            widget.transitionBuilder ??
                            AnimatedSwitcher.defaultTransitionBuilder,
                        child: Material(
                          key: ValueKey(_revision),
                          color: background,
                          borderRadius: BorderRadius.circular(
                            config.toasts?.radius ??
                                config.radius ??
                                config.tokens.radius,
                          ),
                          child: Padding(
                            padding:
                                config.toasts?.padding ??
                                config.contentPadding ??
                                config.tokens.cardPadding,
                            child:
                                _child ??
                                Text(
                                  _message!,
                                  maxLines: config.toasts?.maxLines,
                                  style: theme.textTheme.bodyMedium
                                      ?.copyWith(color: foreground)
                                      .merge(config.toasts?.textStyle),
                                ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
