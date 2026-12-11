import 'internal/wb_input_decoration.dart';

import 'package:widgets_box/src/foundation/theme/wb_theme.dart';
import 'package:widgets_box/src/foundation/theme/overlays_input_state_themes.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgets_box/src/foundation/localization/wb_localizations.dart';

import 'package:widgets_box/src/components/inputs/wb_field_label.dart';

/// A titled dropdown form field — the `CustomDropdownButtonFormField` every app
/// re-implements. Supply either ready [items] or a plain [options] list plus an
/// [itemLabel] mapper; the field integrates with `Form` validation/saving.
class WBDropdownField<T> extends StatelessWidget {
  final String? title;
  final String? hintText;
  final T? value;

  /// Pre-built menu items. Takes precedence over [options].
  final List<DropdownMenuItem<T>>? items;

  /// Plain values, rendered via [itemLabel] (defaults to `toString`).
  final List<T>? options;
  final String Function(T value)? itemLabel;

  final ValueChanged<T?>? onChanged;
  final FormFieldSetter<T>? onSaved;
  final FormFieldValidator<T>? validator;
  final bool isRequired;
  final bool enabled;
  final double? radius;
  final WBDropdownTheme? configuration;
  final InputDecoration? decoration;
  final TextStyle? style;
  final Widget? prefixIcon;

  const WBDropdownField({
    super.key,
    this.title,
    this.hintText,
    this.value,
    this.items,
    this.options,
    this.itemLabel,
    this.onChanged,
    this.onSaved,
    this.validator,
    this.isRequired = false,
    this.enabled = true,
    this.radius,
    this.configuration,
    this.decoration,
    this.style,
    this.prefixIcon,
  });

  List<DropdownMenuItem<T>> _resolveItems() {
    if (items != null) return items!;
    final opts = options ?? const [];
    return opts
        .map(
          (o) => DropdownMenuItem<T>(
            value: o,
            child: Text(itemLabel?.call(o) ?? o.toString()),
          ),
        )
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final config =
        (WBTheme.of(context).component<WBDropdownTheme>() ??
                const WBDropdownTheme())
            .merge(configuration);
    final root = WBTheme.of(context);
    return SizedBox(
      width: root.inputs?.width ?? root.width,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (title != null) WBFieldLabel(title!, isRequired: isRequired),
          ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: root.inputs?.height ?? root.height ?? 0,
            ),
            child: DropdownButtonFormField<T>(
              initialValue: value,
              isExpanded: config.isExpanded ?? true,
              isDense: config.isDense ?? true,
              style: style ?? config.style ?? WBTheme.of(context).inputs?.style,
              itemHeight: config.itemHeight ?? kMinInteractiveDimension,
              menuMaxHeight: config.menuMaxHeight,
              icon: config.icon,
              iconSize: config.iconSize ?? 24,
              iconEnabledColor: config.iconEnabledColor,
              iconDisabledColor: config.iconDisabledColor,
              dropdownColor: config.dropdownColor,
              borderRadius: config.borderRadius,
              padding: config.padding,
              alignment: config.alignment ?? AlignmentDirectional.centerStart,
              autovalidateMode: config.autovalidateMode,
              items: _resolveItems(),
              onChanged: enabled ? onChanged : null,
              onSaved: onSaved,
              validator: (value) {
                if (isRequired && value == null) {
                  return WBLocalizations.of(context).required;
                }
                return validator?.call(value);
              },
              decoration: WBInputDecoration.resolve(
                context,
                decoration: decoration ?? config.decoration,
                hintText: hintText,
                prefixIcon: prefixIcon,
                radius: radius,
                fallbackRadius: root.tokens.radius,
                enabled: enabled && onChanged != null,
                filled:
                    root.inputs?.decoration?.filled ??
                    root.inputs?.filled ??
                    (!enabled ? true : null),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
