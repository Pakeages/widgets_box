import 'package:widgets_box/src/foundation/theme/wb_theme.dart';
import 'package:widgets_box/src/foundation/theme/wb_detail_row_theme.dart';
import 'package:material_ui/material_ui.dart';

/// Orientation for [WBDetailRow].
enum WBDetailAxis {
  /// Label and value on one line, pushed to opposite ends.
  horizontal,

  /// Label above, value below.
  vertical,
}

/// A label/value pair — the `SummaryRow` / `DetailRow` / `InfoRow` shape used
/// across detail and summary screens.
///
/// ```dart
/// WBDetailRow(label: 'Status', valueWidget: WBStatusBadge(label: 'Paid'));
/// WBDetailRow(label: 'Phone', value: '+20 100 000 0000', leadingIcon: Icons.phone);
/// WBDetailRow.money(label: 'Total', value: 20000, total: true); // via valueBuilder
/// ```
class WBDetailRow extends StatelessWidget {
  final double? verticalSpacing;
  final double? spacing;
  final double? valueIconSpacing;
  final double? iconSpacing;
  final Color? iconColor;
  final double? iconSize;
  final String label;

  /// Plain text value. Ignored when [valueWidget] is provided.
  final String? value;

  /// A custom value widget (badge, money, link); wins over [value].
  final Widget? valueWidget;

  final IconData? leadingIcon;

  /// Tints the value (e.g. red/green for debit/credit).
  final Color? valueColor;

  /// Bolds both label and value (totals).
  final bool? emphasized;

  final WBDetailAxis? axis;
  final EdgeInsetsGeometry? padding;
  final TextStyle? labelStyle;
  final TextStyle? valueStyle;

  /// Makes the value tappable (e.g. call/copy a phone number).
  final VoidCallback? onTap;

  /// Forces the value to render left-to-right regardless of locale — required
  /// for phone numbers so the leading `+`/country code never reorders.
  final bool isPhone;

  /// An icon shown immediately before the value.
  final IconData? valueIcon;

  /// Horizontal-layout flex weights for label vs value. Default 1:1-ish
  /// (label expands, value flexes).
  final int? labelFlex;
  final int? valueFlex;

  const WBDetailRow({
    this.verticalSpacing,
    this.spacing,
    this.valueIconSpacing,
    this.iconSpacing,
    this.iconColor,
    this.iconSize,
    super.key,
    required this.label,
    this.value,
    this.valueWidget,
    this.leadingIcon,
    this.valueColor,
    this.emphasized,
    this.axis,
    this.padding,
    this.labelStyle,
    this.valueStyle,
    this.onTap,
    this.isPhone = false,
    this.valueIcon,
    this.labelFlex,
    this.valueFlex,
  });

  /// Convenience for money rows: formats [value] with [format] (defaults to a
  /// grouped integer, dropping a trailing `.00`) and bolds it when [total].
  factory WBDetailRow.money({
    Key? key,
    required String label,
    required num value,
    String Function(num value)? format,
    bool total = false,
    Color? valueColor,
    WBDetailAxis? axis,
    EdgeInsetsGeometry? padding,
  }) {
    final text = (format ?? _defaultMoney)(value);
    return WBDetailRow(
      key: key,
      label: label,
      value: text,
      emphasized: total,
      valueColor: valueColor,
      axis: axis,
      padding: padding,
    );
  }

  static String _defaultMoney(num value) {
    final rounded = value == value.roundToDouble()
        ? value.toStringAsFixed(0)
        : value.toStringAsFixed(2);
    // Group thousands with commas.
    final parts = rounded.split('.');
    final intPart = parts[0].replaceAllMapped(
      RegExp(r'(\d)(?=(\d{3})+$)'),
      (m) => '${m[1]},',
    );
    return parts.length > 1 ? '$intPart.${parts[1]}' : intPart;
  }

  @override
  Widget build(BuildContext context) {
    final config = WBTheme.of(context).component<WBDetailRowTheme>();
    final verticalSpacing =
        this.verticalSpacing ??
        config?.verticalSpacing ??
        WBTheme.of(context).tokens.gapOverride ??
        4;
    final spacing =
        this.spacing ??
        config?.spacing ??
        WBTheme.of(context).tokens.gapOverride ??
        12;
    final valueIconSpacing =
        this.valueIconSpacing ??
        config?.valueIconSpacing ??
        WBTheme.of(context).tokens.gapOverride ??
        4;
    final iconSpacing =
        this.iconSpacing ??
        config?.iconSpacing ??
        WBTheme.of(context).tokens.gapOverride ??
        6;
    final iconColor = this.iconColor ?? config?.iconColor;
    final iconSize = this.iconSize ?? config?.iconSize ?? 16;
    final valueColor = this.valueColor ?? config?.valueColor;
    final emphasized = this.emphasized ?? config?.emphasized ?? false;
    final axis = this.axis ?? config?.axis ?? WBDetailAxis.horizontal;
    final padding =
        this.padding ?? config?.padding ?? WBTheme.of(context).contentPadding;
    final labelStyle =
        config?.labelStyle?.merge(this.labelStyle) ?? this.labelStyle;
    final valueStyle =
        config?.valueStyle?.merge(this.valueStyle) ?? this.valueStyle;
    final labelFlex = this.labelFlex ?? config?.labelFlex;
    final valueFlex = this.valueFlex ?? config?.valueFlex;

    final theme = Theme.of(context);
    final weight = emphasized ? FontWeight.bold : null;

    final labelWidget = Text(
      label,
      style:
          labelStyle ??
          theme.textTheme.bodySmall?.copyWith(
            color: emphasized ? null : theme.hintColor,
            fontWeight: weight,
          ),
    );

    Widget valueText =
        valueWidget ??
        Text(
          value ?? '',
          textAlign: axis == WBDetailAxis.horizontal
              ? TextAlign.end
              : TextAlign.start,
          style:
              valueStyle ??
              theme.textTheme.bodyMedium?.copyWith(
                color: valueColor,
                fontWeight: weight,
              ),
        );
    if (valueIcon != null) {
      valueText = Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            valueIcon,
            size: iconSize,
            color: valueColor ?? iconColor ?? theme.hintColor,
          ),
          SizedBox(width: valueIconSpacing),
          Flexible(child: valueText),
        ],
      );
    }
    if (isPhone) {
      valueText = Directionality(
        textDirection: TextDirection.ltr,
        child: valueText,
      );
    }
    Widget valuePart = valueText;
    if (onTap != null) {
      valuePart = GestureDetector(onTap: onTap, child: valuePart);
    }

    final content = axis == WBDetailAxis.horizontal
        ? Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (leadingIcon != null) ...[
                Icon(
                  leadingIcon,
                  size: iconSize,
                  color: iconColor ?? theme.hintColor,
                ),
                SizedBox(width: iconSpacing),
              ],
              Expanded(flex: labelFlex ?? 1, child: labelWidget),
              SizedBox(width: spacing),
              (valueFlex != null)
                  ? Expanded(flex: valueFlex, child: valuePart)
                  : Flexible(child: valuePart),
            ],
          )
        : Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              labelWidget,
              SizedBox(height: verticalSpacing),
              valuePart,
            ],
          );

    return Padding(
      padding: padding ?? const EdgeInsets.symmetric(vertical: 6),
      child: content,
    );
  }
}
