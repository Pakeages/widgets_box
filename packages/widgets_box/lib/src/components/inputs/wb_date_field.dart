import 'internal/wb_input_decoration.dart';

import 'package:widgets_box/src/foundation/theme/wb_theme.dart';
import 'package:widgets_box/src/foundation/theme/overlays_input_state_themes.dart';
import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';

import 'wb_field_label.dart';

/// Controlled date selection without allocating an editing controller per build.
class WBDateField extends StatelessWidget {
  final String? title;
  final String? hintText;
  final DateTime? value;
  final ValueChanged<DateTime>? onChanged;
  final DateTime? firstDate;
  final DateTime? lastDate;
  final DateTime? reference;
  final String? pattern;
  final WBDateTheme? configuration;
  final InputDecoration? decoration;
  final TextStyle? style;
  final bool enabled;
  final bool isRequired;
  final double? radius;
  final Widget? prefixIcon;
  const WBDateField({
    super.key,
    this.title,
    this.hintText,
    this.value,
    this.onChanged,
    this.firstDate,
    this.lastDate,
    this.reference,
    this.pattern,
    this.configuration,
    this.decoration,
    this.style,
    this.enabled = true,
    this.isRequired = false,
    this.radius,
    this.prefixIcon,
  });
  Future<void> _pick(BuildContext context) async {
    final config =
        (WBTheme.of(context).component<WBDateTheme>() ?? const WBDateTheme())
            .merge(configuration);
    final now = reference ?? DateTime.now();
    final first = DateUtils.dateOnly(firstDate ?? DateTime(now.year - 100));
    final last = DateUtils.dateOnly(lastDate ?? DateTime(now.year + 100));
    if (first.isAfter(last)) {
      throw ArgumentError('firstDate must not be after lastDate');
    }
    var initial = DateUtils.dateOnly(value ?? now);
    if (initial.isBefore(first)) initial = first;
    if (initial.isAfter(last)) initial = last;
    final picked = await showDatePicker(
      context: context,
      currentDate: now,
      initialEntryMode: config.initialEntryMode ?? DatePickerEntryMode.calendar,
      initialDatePickerMode: config.initialDatePickerMode ?? DatePickerMode.day,
      builder: config.pickerBuilder,
      barrierColor: config.barrierColor,
      barrierDismissible: config.barrierDismissible ?? true,
      useRootNavigator: config.useRootNavigator ?? true,
      locale: config.locale,
      textDirection: config.textDirection,
      helpText: config.helpText,
      cancelText: config.cancelText,
      confirmText: config.confirmText,
      initialDate: initial,
      firstDate: first,
      lastDate: last,
    );
    if (context.mounted && picked != null) onChanged?.call(picked);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final config =
        (WBTheme.of(context).component<WBDateTheme>() ?? const WBDateTheme())
            .merge(configuration);
    final tokens = WBTheme.of(context).tokens;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final root = WBTheme.of(context);
    return SizedBox(
      width: root.inputs?.width ?? root.width,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null) ...[
            WBFieldLabel(title!, isRequired: isRequired),
            SizedBox(height: config.labelGap ?? tokens.gap),
          ],
          Semantics(
            button: true,
            enabled: enabled && onChanged != null,
            child: InkWell(
              onTap: enabled && onChanged != null ? () => _pick(context) : null,
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: root.inputs?.height ?? root.height ?? 0,
                ),
                child: InputDecorator(
                  isEmpty: value == null,
                  decoration: WBInputDecoration.resolve(
                    context,
                    decoration: decoration ?? config.decoration,
                    enabled: enabled && onChanged != null,
                    hintText: hintText,
                    prefixIcon:
                        prefixIcon ??
                        config.prefixIcon ??
                        const Icon(Icons.calendar_today, size: 18),
                    radius: radius,
                    fallbackRadius: root.tokens.radius,
                  ),
                  child: Text(
                    value == null
                        ? hintText ?? ''
                        : DateFormat(
                            pattern ?? config.pattern ?? 'd MMM y',
                            locale,
                          ).format(value!),
                    style: value == null
                        ? config.hintStyle ??
                              theme.textTheme.bodyMedium?.copyWith(
                                color: theme.hintColor,
                              )
                        : style ??
                              config.style ??
                              WBTheme.of(context).inputs?.style ??
                              theme.textTheme.bodyMedium,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
