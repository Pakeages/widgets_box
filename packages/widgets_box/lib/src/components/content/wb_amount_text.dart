import 'package:widgets_box/src/foundation/theme/wb_theme.dart';
import 'package:widgets_box/src/foundation/theme/wb_amount_text_theme.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgets_box/src/formatting/wb_number_formatter.dart';

/// A price/amount display with an optional struck-through original price and a
/// currency suffix — the `AmountWidget` / `PriceText` every app re-implements.
///
/// The amount is grouped with thousands separators and trailing `.00` is
/// trimmed by default (override with [format]); pass [oldPrice] to show a
/// discount.
class WBAmountText extends StatelessWidget {
  final num amount;
  final num? oldPrice;
  final String? currency;
  final TextStyle? style;
  final TextStyle? currencyStyle;
  final TextStyle? oldPriceStyle;
  final Color? color;
  final double? spacing;

  /// Formats a raw number to its display string. Defaults to grouped digits
  /// with up to two decimals and no trailing `.00`.
  final String Function(num value)? format;

  const WBAmountText({
    super.key,
    required this.amount,
    this.oldPrice,
    this.currency,
    this.style,
    this.currencyStyle,
    this.oldPriceStyle,
    this.color,
    this.spacing,
    this.format,
  });

  @override
  Widget build(BuildContext context) {
    final config = WBTheme.of(context).component<WBAmountTextTheme>();
    final style = config?.style?.merge(this.style) ?? this.style;
    final currencyStyle =
        config?.currencyStyle?.merge(this.currencyStyle) ?? this.currencyStyle;
    final oldPriceStyle =
        config?.oldPriceStyle?.merge(this.oldPriceStyle) ?? this.oldPriceStyle;
    final color = this.color ?? config?.color;
    final spacing =
        this.spacing ??
        config?.spacing ??
        WBTheme.of(context).tokens.gapOverride ??
        6;

    final theme = Theme.of(context);
    final formatter = WBNumberFormatter(
      locale: Localizations.localeOf(context).toLanguageTag(),
    );
    String formatted(num value) =>
        format?.call(value) ??
        formatter.decimal(value, maximumFractionDigits: 2);
    final amountStyle =
        (style ??
                theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ))
            ?.copyWith(color: color);
    final curStyle =
        currencyStyle ??
        amountStyle?.copyWith(
          fontWeight: FontWeight.w500,
          color: (color ?? amountStyle.color)?.withValues(alpha: 0.7),
        );

    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.baseline,
      textBaseline: TextBaseline.alphabetic,
      children: [
        Text(formatted(amount), style: amountStyle),
        if (currency != null) ...[
          SizedBox(width: spacing / 2),
          Text(currency!, style: curStyle),
        ],
        if (oldPrice != null) ...[
          SizedBox(width: spacing),
          Text(
            formatted(oldPrice!),
            style:
                oldPriceStyle ??
                theme.textTheme.bodySmall?.copyWith(
                  color: theme.hintColor,
                  decoration: TextDecoration.lineThrough,
                ),
          ),
        ],
      ],
    );
  }
}
