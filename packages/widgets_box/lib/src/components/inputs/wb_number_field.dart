import 'package:widgets_box/src/foundation/theme/wb_theme.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgets_box/src/foundation/localization/wb_localizations.dart';

import 'wb_text_field.dart';

class WBNumberField extends StatelessWidget {
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final String? title;
  final String? hintText;
  final FormFieldValidator<String>? validator;
  final ValueChanged<String>? onChanged;
  final bool signed;
  final bool decimal;
  final bool enabled;
  final WBInputTheme? config;
  final InputDecoration? decoration;
  final WBInputOptions options;
  const WBNumberField({
    super.key,
    this.controller,
    this.focusNode,
    this.title,
    this.hintText,
    this.validator,
    this.onChanged,
    this.signed = false,
    this.decimal = false,
    this.enabled = true,
    this.options = const WBInputOptions(),
    this.config,
    this.decoration,
  });
  @override
  Widget build(BuildContext context) => WBTextField(
    controller: controller,
    config: config,
    decoration: decoration,
    focusNode: focusNode,
    title: title ?? WBLocalizations.of(context).number,
    hintText: hintText ?? WBLocalizations.of(context).pleaseEnterNumber,
    validator: validator,
    onChanged: onChanged,
    enabled: enabled,
    keyboardType: TextInputType.numberWithOptions(
      signed: signed,
      decimal: decimal,
    ),
    textDirection: TextDirection.ltr,
    options: options,
  );
}
