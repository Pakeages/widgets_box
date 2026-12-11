import 'internal/wb_button_style.dart';

import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:widgets_box/src/foundation/theme/wb_theme.dart';

import 'wb_button_variant.dart';
export 'wb_button_variant.dart';

/// A themed action. Async callbacks are guarded against duplicate activation.
class WBButton extends StatefulWidget {
  final String label;
  final FutureOr<void> Function()? onPressed;
  final FutureOr<void> Function()? onLongPress;
  final WBButtonVariant variant;
  final Widget? icon;
  final bool? iconAtEnd;
  final WBButtonTheme? config;
  final ButtonStyle? style;
  final bool? gradientEnabled;
  final WidgetBuilder? loadingBuilder;
  final Widget? child;
  final bool isLoading;
  final bool enabled;
  final double? width;
  final double? maxWidth;
  final double? height;
  final double? radius;
  final EdgeInsetsGeometry? padding;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final Color? disabledBackgroundColor;
  final Color? disabledForegroundColor;
  final Color? borderColor;
  final Gradient? gradient;
  final FocusNode? focusNode;
  final bool autofocus;
  final String? semanticsIdentifier;
  final TextStyle? labelStyle;

  const WBButton({
    super.key,
    required this.label,
    this.onPressed,
    this.onLongPress,
    this.variant = WBButtonVariant.primary,
    this.icon,
    this.iconAtEnd,
    this.config,
    this.style,
    this.gradientEnabled,
    this.loadingBuilder,
    this.child,
    this.isLoading = false,
    this.enabled = true,
    this.width,
    this.maxWidth,
    this.height,
    this.radius,
    this.padding,
    this.backgroundColor,
    this.foregroundColor,
    this.disabledBackgroundColor,
    this.disabledForegroundColor,
    this.borderColor,
    this.gradient,
    this.focusNode,
    this.autofocus = false,
    this.semanticsIdentifier,
    this.labelStyle,
  });

  @override
  State<WBButton> createState() => _WBButtonState();
}

class _WBButtonState extends State<WBButton> {
  bool _pending = false;
  bool get _busy => _pending || widget.isLoading;
  Future<void> _invoke(FutureOr<void> Function() action) async {
    if (_busy || !widget.enabled) return;
    setState(() => _pending = true);
    try {
      await action();
    } finally {
      if (mounted) setState(() => _pending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final config = WBTheme.of(context);
    final family = WBButtonStyles.family(context, widget);
    var style = WBButtonStyles.resolve(context, widget);
    final scheme = Theme.of(context).colorScheme;
    final fg = style.foregroundColor?.resolve({}) ?? scheme.onPrimary;
    final bg = style.backgroundColor?.resolve({}) ?? scheme.primary;
    final gradient = (widget.gradientEnabled ?? family.gradientEnabled ?? true)
        ? widget.gradient ?? family.gradient
        : null;
    final atEnd = widget.iconAtEnd ?? family.iconAtEnd ?? false;
    if (_busy) {
      style = style.copyWith(
        foregroundColor: WidgetStatePropertyAll(fg),
        backgroundColor: WidgetStatePropertyAll(bg),
      );
    } else if (gradient != null && widget.enabled) {
      style = style.copyWith(
        backgroundColor: const WidgetStatePropertyAll(Colors.transparent),
      );
    }

    final content =
        widget.child ??
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (widget.icon != null && !atEnd) ...[
              widget.icon!,
              SizedBox(width: family.iconGap ?? config.tokens.gap),
            ],
            Flexible(
              child: Text(
                widget.label,
                textAlign: TextAlign.center,
                style: null,
              ),
            ),
            if (widget.icon != null && atEnd) ...[
              SizedBox(width: family.iconGap ?? config.tokens.gap),
              widget.icon!,
            ],
          ],
        );
    final button = ElevatedButton(
      focusNode: widget.focusNode,
      autofocus: widget.autofocus,
      onPressed: widget.enabled && !_busy && widget.onPressed != null
          ? () => _invoke(widget.onPressed!)
          : null,
      onLongPress: widget.enabled && !_busy && widget.onLongPress != null
          ? () => _invoke(widget.onLongPress!)
          : null,
      style: style,
      child: _busy
          ? Semantics(
              label: widget.label,
              child: ExcludeSemantics(
                child:
                    widget.loadingBuilder?.call(context) ??
                    family.loadingBuilder?.call(context) ??
                    SizedBox.square(
                      dimension: family.indicatorSize ?? 20,
                      child: CircularProgressIndicator(
                        strokeWidth: family.indicatorStrokeWidth ?? 2,
                        color: fg,
                      ),
                    ),
              ),
            )
          : content,
    );
    return Semantics(
      identifier: widget.semanticsIdentifier,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth:
              widget.maxWidth ??
              widget.width ??
              widget.style?.fixedSize?.resolve({})?.width ??
              family.width ??
              config.width ??
              double.infinity,
        ),
        child: SizedBox(
          width: widget.width,
          child: DecoratedBox(
            decoration: ShapeDecoration(
              gradient: widget.enabled && !_busy ? gradient : null,
              shape: style.shape?.resolve({}) ?? const RoundedRectangleBorder(),
            ),
            child: button,
          ),
        ),
      ),
    );
  }
}
