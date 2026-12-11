import 'wb_no_arabic_letters_formatter.dart';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

/// Less frequent native input options, shared by composed field variants.
@immutable
class WBInputOptions {
  final AutovalidateMode autovalidateMode;
  final TextInputAction? textInputAction;
  final TextCapitalization textCapitalization;
  final List<TextInputFormatter>? inputFormatters;
  final bool autofocus;
  final bool autocorrect;
  final bool enableSuggestions;
  final bool enableInteractiveSelection;
  final bool obscureText;
  final String obscuringCharacter;
  final TextAlign textAlign;
  final TextAlignVertical? textAlignVertical;
  final TextStyle? style;
  final Color? cursorColor;
  final double? cursorWidth;
  final double? cursorHeight;
  final Radius? cursorRadius;
  final bool? showCursor;
  final Brightness? keyboardAppearance;
  final ScrollController? scrollController;
  final EdgeInsets scrollPadding;
  final bool expands;
  final String? restorationId;
  final InputCounterWidgetBuilder? buildCounter;
  final EditableTextContextMenuBuilder? contextMenuBuilder;
  final TapRegionCallback? onTapOutside;
  final MouseCursor? mouseCursor;

  const WBInputOptions({
    this.autovalidateMode = AutovalidateMode.disabled,
    this.textInputAction,
    this.textCapitalization = TextCapitalization.none,
    this.inputFormatters,
    this.autofocus = false,
    this.autocorrect = true,
    this.enableSuggestions = true,
    this.enableInteractiveSelection = true,
    this.obscureText = false,
    this.obscuringCharacter = '•',
    this.textAlign = TextAlign.start,
    this.textAlignVertical,
    this.style,
    this.cursorColor,
    this.cursorWidth,
    this.cursorHeight,
    this.cursorRadius,
    this.showCursor,
    this.keyboardAppearance,
    this.scrollController,
    this.scrollPadding = const EdgeInsets.all(20),
    this.expands = false,
    this.restorationId,
    this.buildCounter,
    this.contextMenuBuilder,
    this.onTapOutside,
    this.mouseCursor,
  });

  /// Appends the guard after caller formatters, preserving all native options.
  WBInputOptions withoutArabicLetters() => copyWith(
    inputFormatters: List.unmodifiable([
      ...?inputFormatters?.where((f) => f is! WBNoArabicLettersFormatter),
      const WBNoArabicLettersFormatter(),
    ]),
  );

  WBInputOptions copyWith({
    List<TextInputFormatter>? inputFormatters,
    bool? obscureText,
    bool? autofocus,
    bool? autocorrect,
    bool? enableSuggestions,
  }) => WBInputOptions(
    autovalidateMode: autovalidateMode,
    textInputAction: textInputAction,
    textCapitalization: textCapitalization,
    inputFormatters: inputFormatters ?? this.inputFormatters,
    autofocus: autofocus ?? this.autofocus,
    autocorrect: autocorrect ?? this.autocorrect,
    enableSuggestions: enableSuggestions ?? this.enableSuggestions,
    enableInteractiveSelection: enableInteractiveSelection,
    obscureText: obscureText ?? this.obscureText,
    obscuringCharacter: obscuringCharacter,
    textAlign: textAlign,
    textAlignVertical: textAlignVertical,
    style: style,
    cursorColor: cursorColor,
    cursorWidth: cursorWidth,
    cursorHeight: cursorHeight,
    cursorRadius: cursorRadius,
    showCursor: showCursor,
    keyboardAppearance: keyboardAppearance,
    scrollController: scrollController,
    scrollPadding: scrollPadding,
    expands: expands,
    restorationId: restorationId,
    buildCounter: buildCounter,
    contextMenuBuilder: contextMenuBuilder,
    onTapOutside: onTapOutside,
    mouseCursor: mouseCursor,
  );
}
