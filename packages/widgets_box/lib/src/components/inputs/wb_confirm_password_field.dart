import 'package:widgets_box/src/foundation/theme/wb_theme.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgets_box/src/foundation/localization/wb_localizations.dart';
import 'package:widgets_box/src/validation/wb_validation_messages.dart';
import 'package:widgets_box/src/validation/wb_validators.dart';

import 'wb_password_field.dart';
import 'wb_input_options.dart';

class WBConfirmPasswordField extends StatelessWidget {
  final String? Function() password;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final String? title;
  final String? hintText;

  /// Opt in only when the host intentionally supports Arabic-script input
  /// (for example, existing Unicode passwords). Defaults to blocked user edits.
  final bool allowArabicLetters;
  final bool enabled;
  final WBInputTheme? config;
  final InputDecoration? decoration;
  final WBInputOptions options;
  const WBConfirmPasswordField({
    super.key,
    required this.password,
    this.controller,
    this.focusNode,
    this.title,
    this.hintText,
    this.enabled = true,
    this.allowArabicLetters = false,
    this.options = const WBInputOptions(),
    this.config,
    this.decoration,
  });
  @override
  Widget build(BuildContext context) {
    final strings = WBLocalizations.of(context);
    return WBPasswordField(
      controller: controller,
      config: config,
      decoration: decoration,
      focusNode: focusNode,
      title: title ?? strings.confirmPassword,
      hintText: hintText ?? strings.pleaseConfirmPassword,
      enabled: enabled,
      allowArabicLetters: allowArabicLetters,
      options: options,
      validator: WBValidationMessages(strings)
          .validator(WBValidators.confirmPassword(password)),
    );
  }
}
