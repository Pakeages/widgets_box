import 'package:widgets_box/src/foundation/theme/wb_theme.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgets_box/src/components/buttons/wb_icon_button.dart';
import 'package:widgets_box/src/foundation/localization/wb_localizations.dart';

import 'wb_text_field.dart';

class WBPasswordField extends StatefulWidget {
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final String? title;
  final String? hintText;
  final FormFieldValidator<String>? validator;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;

  /// Overrides the local/inherited input policy. Null inherits; the final
  /// default blocks Arabic letters. True supports intentional Unicode input.
  final bool? allowArabicLetters;
  final bool enabled;
  final bool isRequired;
  final bool autofocus;
  final WBInputTheme? config;
  final InputDecoration? decoration;
  final WBInputOptions options;
  final String? initialValue;
  const WBPasswordField({
    super.key,
    this.controller,
    this.focusNode,
    this.title,
    this.hintText,
    this.validator,
    this.onChanged,
    this.onSubmitted,
    this.enabled = true,
    this.allowArabicLetters,
    this.isRequired = false,
    this.autofocus = false,
    this.options = const WBInputOptions(),
    this.config,
    this.decoration,
    this.initialValue,
  });
  @override
  State<WBPasswordField> createState() => _WBPasswordFieldState();
}

class _WBPasswordFieldState extends State<WBPasswordField> {
  bool _obscured = true;
  @override
  Widget build(BuildContext context) {
    final strings = WBLocalizations.of(context);
    return WBTextField(
      controller: widget.controller,
      config: widget.config,
      decoration: widget.decoration,
      initialValue: widget.initialValue,
      focusNode: widget.focusNode,
      title: widget.title ?? strings.password,
      hintText: widget.hintText ?? strings.enterPassword,
      validator: widget.validator,
      onChanged: widget.onChanged,
      onSubmitted: widget.onSubmitted,
      enabled: widget.enabled,
      isRequired: widget.isRequired,
      textDirection: TextDirection.ltr,
      keyboardType: TextInputType.visiblePassword,
      autofillHints: const [AutofillHints.password],
      options: widget.options
          .withArabicLetterPolicy(
            context,
            config: widget.config,
            allowArabicLetters: widget.allowArabicLetters,
          )
          .copyWith(
            obscureText: _obscured,
            autofocus: widget.autofocus || widget.options.autofocus,
            autocorrect: false,
            enableSuggestions: false,
          ),
      suffixIcon: WBIconButton(
        label: _obscured ? strings.showPassword : strings.hidePassword,
        enabled: widget.enabled,
        icon: Icon(
          _obscured ? Icons.visibility_outlined : Icons.visibility_off_outlined,
        ),
        onPressed: () => setState(() => _obscured = !_obscured),
      ),
    );
  }
}
