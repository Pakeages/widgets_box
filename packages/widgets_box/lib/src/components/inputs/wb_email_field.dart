import 'package:widgets_box/src/foundation/theme/wb_theme.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgets_box/src/foundation/localization/wb_localizations.dart';

import 'wb_text_field.dart';

class WBEmailField extends StatelessWidget {
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final String? title;
  final String? hintText;
  final String? initialValue;
  final FormFieldValidator<String>? validator;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;

  /// Overrides the local/inherited input policy. Null inherits; the final
  /// default blocks Arabic letters. True supports intentional Unicode input.
  final bool? allowArabicLetters;
  final bool enabled;
  final bool isRequired;
  final WBInputTheme? config;
  final InputDecoration? decoration;
  final WBInputOptions options;
  const WBEmailField({
    super.key,
    this.controller,
    this.focusNode,
    this.title,
    this.hintText,
    this.initialValue,
    this.validator,
    this.onChanged,
    this.onSubmitted,
    this.enabled = true,
    this.allowArabicLetters,
    this.isRequired = false,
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
    title: title ?? WBLocalizations.of(context).email,
    hintText: hintText ?? WBLocalizations.of(context).enterEmail,
    initialValue: initialValue,
    validator: validator,
    onChanged: onChanged,
    onSubmitted: onSubmitted,
    enabled: enabled,
    isRequired: isRequired,
    keyboardType: TextInputType.emailAddress,
    textDirection: TextDirection.ltr,
    autofillHints: const [AutofillHints.email],
    options: options.withArabicLetterPolicy(
      context,
      config: config,
      allowArabicLetters: allowArabicLetters,
    ),
  );
}
