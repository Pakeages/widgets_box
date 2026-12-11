import 'wb_input_decoration.dart';

import 'package:material_ui/material_ui.dart';
import 'package:widgets_box/src/components/inputs/wb_text_field.dart';
import 'package:widgets_box/src/foundation/theme/wb_theme.dart';

/// Native editing implementation; does not own caller controllers or focus.
class WBFieldInput extends StatelessWidget {
  final WBTextField field;
  const WBFieldInput({super.key, required this.field});
  @override
  Widget build(BuildContext context) {
    final config = WBTheme.of(context);
    final family = (config.inputs ?? const WBInputTheme()).merge(field.config);
    final o = field.options;
    final decoration = WBInputDecoration.resolve(
      context,
      decoration: field.decoration,
      config: field.config,
      hintText: field.hintText,
      labelText: field.labelText,
      hintTextDirection: field.textDirection,
      prefixIcon: field.prefixIcon,
      suffixIcon: field.suffixIcon,
      enabled: field.enabled,
    );
    return TextFormField(
      controller: field.controller,
      focusNode: field.focusNode,
      initialValue: field.initialValue,
      decoration: decoration,
      enabled: field.enabled,
      readOnly: field.readOnly,
      keyboardType: field.keyboardType,
      textDirection: field.textDirection,
      minLines: o.expands ? null : field.minLines,
      maxLines: o.expands ? null : field.maxLines,
      maxLength: field.maxLength,
      onChanged: field.onChanged,
      onFieldSubmitted: field.onSubmitted,
      onSaved: field.onSaved,
      onEditingComplete: field.onEditingComplete,
      onTap: field.onTap,
      validator: (value) => field.validate(context, value),
      autofillHints: field.autofillHints,
      autovalidateMode: o.autovalidateMode,
      textInputAction: o.textInputAction,
      textCapitalization: o.textCapitalization,
      inputFormatters: o.inputFormatters,
      autofocus: o.autofocus,
      autocorrect: o.autocorrect,
      enableSuggestions: o.enableSuggestions,
      enableInteractiveSelection: o.enableInteractiveSelection,
      obscureText: o.obscureText,
      obscuringCharacter: o.obscuringCharacter,
      textAlign: o.textAlign,
      textAlignVertical: o.textAlignVertical,
      style: family.style?.merge(o.style) ?? o.style,
      cursorColor: o.cursorColor ?? family.cursorColor,
      cursorWidth: o.cursorWidth ?? family.cursorWidth ?? 2,
      cursorHeight: o.cursorHeight ?? family.cursorHeight,
      cursorRadius: o.cursorRadius ?? family.cursorRadius,
      showCursor: o.showCursor ?? family.showCursor,
      keyboardAppearance: o.keyboardAppearance ?? family.keyboardAppearance,
      scrollController: o.scrollController,
      scrollPadding: o.scrollPadding,
      expands: o.expands,
      restorationId: o.restorationId,
      buildCounter: o.buildCounter,
      contextMenuBuilder: o.contextMenuBuilder ?? _menu,
      onTapOutside:
          o.onTapOutside ??
          (_) => FocusManager.instance.primaryFocus?.unfocus(),
      mouseCursor: o.mouseCursor,
    );
  }

  static Widget _menu(BuildContext context, EditableTextState state) =>
      AdaptiveTextSelectionToolbar.buttonItems(
        anchors: state.contextMenuAnchors,
        buttonItems: state.contextMenuButtonItems,
      );
}
