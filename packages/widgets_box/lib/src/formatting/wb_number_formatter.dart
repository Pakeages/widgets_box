import 'package:intl/intl.dart';

/// Display formatting only: no money arithmetic or exchange-rate policy.
class WBNumberFormatter {
  const WBNumberFormatter({required this.locale});
  final String locale;
  String decimal(
    num value, {
    int? decimalDigits,
    int maximumFractionDigits = 3,
  }) {
    final formatter = NumberFormat.decimalPattern(locale);
    formatter.maximumFractionDigits = maximumFractionDigits;
    if (decimalDigits != null) {
      formatter.minimumFractionDigits = decimalDigits;
      formatter.maximumFractionDigits = decimalDigits;
    }
    return formatter.format(value);
  }

  String compact(num value) =>
      NumberFormat.compact(locale: locale).format(value);
  String currency(
    num value, {
    required String name,
    String? symbol,
    int? decimalDigits,
  }) => NumberFormat.currency(
    locale: locale,
    name: name,
    symbol: symbol,
    decimalDigits: decimalDigits,
  ).format(value);

  /// Rejects non-numeric suffixes and non-finite values; accepts locale separators.
  num parseStrict(String value) {
    final formatter = NumberFormat.decimalPattern(locale);
    final parsed = formatter.parse(value.trim());
    if (!parsed.isFinite) {
      throw FormatException('Expected a finite number', value);
    }
    return parsed;
  }
}
