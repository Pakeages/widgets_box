import 'package:material_ui/material_ui.dart';
import 'package:widgets_box/src/foundation/theme/wb_theme.dart';
import 'package:widgets_box/src/foundation/localization/wb_localizations.dart';

import 'internal/wb_field_input.dart';
import 'wb_input_options.dart';
import 'wb_field_label.dart';
export 'wb_input_options.dart';

/// Text entry and label presentation. Validation policy remains caller-owned.
class WBTextField extends StatelessWidget {
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final String? initialValue;
  final String? title;
  final String? hintText;
  final String? labelText;
  final Widget? titleTrailing;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final TextInputType? keyboardType;
  final TextDirection? textDirection;
  final Iterable<String>? autofillHints;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final FormFieldSetter<String>? onSaved;
  final VoidCallback? onEditingComplete;
  final VoidCallback? onTap;
  final FormFieldValidator<String>? validator;
  final bool enabled;
  final bool readOnly;
  final bool isRequired;
  final int? minLines;
  final int? maxLines;
  final int? maxLength;
  final double? maxWidth;
  final InputDecoration? decoration;
  final WBInputTheme? config;
  final WBInputOptions options;
  final String? semanticsIdentifier;

  const WBTextField({
    super.key,
    this.controller,
    this.focusNode,
    this.initialValue,
    this.title,
    this.hintText,
    this.labelText,
    this.titleTrailing,
    this.prefixIcon,
    this.suffixIcon,
    this.keyboardType,
    this.textDirection,
    this.autofillHints,
    this.onChanged,
    this.onSubmitted,
    this.onSaved,
    this.onEditingComplete,
    this.onTap,
    this.validator,
    this.enabled = true,
    this.readOnly = false,
    this.isRequired = false,
    this.minLines,
    this.maxLines = 1,
    this.maxLength,
    this.maxWidth,
    this.decoration,
    this.config,
    this.options = const WBInputOptions(),
    this.semanticsIdentifier,
  }) : assert(controller == null || initialValue == null);

  String? validate(BuildContext context, String? value) {
    if (isRequired && (value == null || value.trim().isEmpty)) {
      return WBLocalizations.of(context).required;
    }
    return validator?.call(value);
  }

  @override
  Widget build(BuildContext context) {
    final theme = WBTheme.of(context);
    final family = (theme.inputs ?? const WBInputTheme()).merge(config);
    final input = Semantics(
      identifier: semanticsIdentifier,
      child: WBFieldInput(field: this),
    );
    return ConstrainedBox(
      constraints: BoxConstraints(
        maxWidth: maxWidth ?? family.width ?? theme.width ?? double.infinity,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null) ...[
            Row(
              children: [
                Expanded(child: WBFieldLabel(title!, isRequired: isRequired)),
                ?titleTrailing,
              ],
            ),
            SizedBox(height: theme.tokens.gap),
          ],
          input,
        ],
      ),
    );
  }
}
