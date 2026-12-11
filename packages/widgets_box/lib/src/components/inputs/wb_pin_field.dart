import 'package:widgets_box/src/foundation/theme/wb_theme.dart';
import 'package:widgets_box/src/foundation/theme/overlays_input_state_themes.dart';

import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

/// One native editor, with decorative cells. Caller-owned resources stay alive.
class WBPinField extends StatefulWidget {
  final WBPinTheme? configuration;
  final int length;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onCompleted;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final double? cellSize;
  final double? spacing;
  final double? radius;
  final bool autofocus;
  final bool obscure;
  final bool enabled;
  final Color? activeColor;
  final Color? borderColor;
  final Color? fillColor;
  final TextStyle? textStyle;
  final String? semanticLabel;
  const WBPinField({
    super.key,
    this.length = 4,
    this.configuration,
    this.onChanged,
    this.onCompleted,
    this.controller,
    this.focusNode,
    this.cellSize,
    this.spacing,
    this.radius,
    this.autofocus = false,
    this.obscure = false,
    this.enabled = true,
    this.activeColor,
    this.borderColor,
    this.fillColor,
    this.textStyle,
    this.semanticLabel,
  }) : assert(length > 0),
       assert(cellSize == null || cellSize > 0),
       assert(spacing == null || spacing >= 0);
  @override
  State<WBPinField> createState() => _WBPinFieldState();
}

class _WBPinFieldState extends State<WBPinField> {
  late TextEditingController _controller;
  late FocusNode _focus;
  @override
  void initState() {
    super.initState();
    _attach();
  }

  void _attach() {
    _controller = widget.controller ?? TextEditingController();
    _focus = widget.focusNode ?? FocusNode();
    _controller.addListener(_rebuild);
    _focus.addListener(_rebuild);
  }

  void _rebuild() {
    if (mounted) setState(() {});
  }

  @override
  void didUpdateWidget(WBPinField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      final previous = _controller.text;
      _controller.removeListener(_rebuild);
      if (oldWidget.controller == null) _controller.dispose();
      _controller = widget.controller ?? TextEditingController(text: previous);
      _controller.addListener(_rebuild);
    }
    if (oldWidget.focusNode != widget.focusNode) {
      _focus.removeListener(_rebuild);
      if (oldWidget.focusNode == null) _focus.dispose();
      _focus = widget.focusNode ?? FocusNode();
      _focus.addListener(_rebuild);
    }
  }

  @override
  void dispose() {
    _controller.removeListener(_rebuild);
    _focus.removeListener(_rebuild);
    if (widget.controller == null) _controller.dispose();
    if (widget.focusNode == null) _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, bounds) {
      final config =
          (WBTheme.of(context).component<WBPinTheme>() ?? const WBPinTheme())
              .merge(widget.configuration);
      final root = WBTheme.of(context);
      final family = root.inputs;
      final cellSize = widget.cellSize ?? config.cellSize ?? 48;
      final spacing = widget.spacing ?? config.spacing ?? 8;
      final gap = bounds.hasBoundedWidth
          ? math.min(spacing, bounds.maxWidth / (widget.length * 2))
          : spacing;
      final size = bounds.hasBoundedWidth
          ? math.min(
              cellSize,
              math.max(
                0.0,
                (bounds.maxWidth - gap * (widget.length - 1)) / widget.length,
              ),
            )
          : cellSize;
      final theme = Theme.of(context);
      final text = _controller.text;
      return Directionality(
        textDirection: TextDirection.ltr,
        child: SizedBox(
          height: math.max(44, size),
          width: size * widget.length + gap * (widget.length - 1),
          child: Stack(
            alignment: Alignment.center,
            children: [
              ExcludeSemantics(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: List.generate(
                    widget.length,
                    (index) => Container(
                      width: size,
                      height: math.max(44, size),
                      alignment: Alignment.center,
                      margin: EdgeInsets.only(
                        right: index == widget.length - 1 ? 0 : gap,
                      ),
                      decoration: BoxDecoration(
                        color:
                            widget.fillColor ??
                            (!widget.enabled
                                ? config.disabledFillColor
                                : null) ??
                            config.fillColor ??
                            family?.fillColor,
                        borderRadius: BorderRadius.circular(
                          widget.radius ??
                              config.radius ??
                              family?.radius ??
                              root.radius ??
                              8,
                        ),
                        border: Border.all(
                          width: config.borderWidth ?? family?.borderWidth ?? 1,
                          color: _focus.hasFocus && index == text.length
                              ? widget.activeColor ??
                                    config.activeColor ??
                                    family?.focusedBorderColor ??
                                    theme.colorScheme.primary
                              : widget.borderColor ??
                                    (!widget.enabled
                                        ? config.disabledBorderColor
                                        : null) ??
                                    config.borderColor ??
                                    (!widget.enabled
                                        ? family?.disabledBorderColor
                                        : null) ??
                                    family?.borderColor ??
                                    theme.colorScheme.outline,
                        ),
                      ),
                      child: Text(
                        index < text.length
                            ? widget.obscure
                                  ? '•'
                                  : text[index]
                            : '',
                        style:
                            widget.textStyle ??
                            config.textStyle ??
                            family?.style ??
                            theme.textTheme.bodyLarge,
                      ),
                    ),
                  ),
                ),
              ),
              Positioned.fill(
                child: TextField(
                  controller: _controller,
                  focusNode: _focus,
                  enabled: widget.enabled,
                  autofocus: widget.autofocus,
                  keyboardType: TextInputType.number,
                  autofillHints: const [AutofillHints.oneTimeCode],
                  showCursor: false,
                  obscureText: widget.obscure,
                  enableInteractiveSelection: true,
                  style: const TextStyle(color: Colors.transparent),
                  decoration: InputDecoration(
                    labelText: widget.semanticLabel,
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    filled: false,
                  ),
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(widget.length),
                  ],
                  onChanged: (value) {
                    widget.onChanged?.call(value);
                    if (value.length == widget.length) {
                      widget.onCompleted?.call(value);
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}
