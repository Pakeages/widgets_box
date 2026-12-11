import 'package:flutter/widgets.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';

import '../foundation/localization/wb_localizations.dart';

/// Explicit timezone policy; no implicit clock reads or global locale changes.
enum WBTimeZone { preserve, utc, local }

class WBDateFormatter {
  const WBDateFormatter({
    required this.locale,
    this.timeZone = WBTimeZone.preserve,
  });
  final String locale;
  final WBTimeZone timeZone;

  /// Call before formatting locale-specific date symbols (e.g. Arabic).
  static Future<void> initializeLocale(String locale) =>
      initializeDateFormatting(locale);
  DateTime _date(DateTime date) => switch (timeZone) {
    WBTimeZone.preserve => date,
    WBTimeZone.utc => date.toUtc(),
    WBTimeZone.local => date.toLocal(),
  };
  String format(DateTime date, {String pattern = 'dd/MM/yyyy'}) =>
      DateFormat(pattern, locale).format(_date(date));

  /// Rejects invalid and overflowing dates. Preserve parses as local time.
  DateTime parseStrict(String value, {required String pattern}) => DateFormat(
    pattern,
    locale,
  ).parseStrict(value, timeZone == WBTimeZone.utc);
  bool isSameDay(DateTime a, DateTime b) => daysBetween(a, b) == 0;
  DateTime startOfDay(DateTime date) {
    final converted = _date(date);
    return converted.isUtc
        ? DateTime.utc(converted.year, converted.month, converted.day)
        : DateTime(converted.year, converted.month, converted.day);
  }

  /// Calendar ordinals deliberately avoid elapsed local hours across DST.
  int daysBetween(DateTime from, DateTime to) {
    final a = _date(from);
    final b = _date(to);
    return DateTime.utc(
      b.year,
      b.month,
      b.day,
    ).difference(DateTime.utc(a.year, a.month, a.day)).inDays;
  }

  String dayLabel(
    DateTime date, {
    required DateTime reference,
    String pattern = 'EEE, d MMM',
  }) {
    final messages = WBLocalizations(
      Locale(locale.split(RegExp('[_-]')).first),
    );
    return switch (daysBetween(reference, date)) {
      0 => messages.today,
      -1 => messages.yesterday,
      1 => messages.tomorrow,
      _ => format(date, pattern: pattern),
    };
  }

  /// Formats a validated 24-hour or 12-hour clock string, with EN/AR periods.
  /// A fixed UTC anchor ensures time-only values never read today's clock.
  String formatTime(String value, {String pattern = 'hh:mm a'}) {
    final match = RegExp(
      r'^(\d{1,2}):(\d{2})(?:\s*(AM|PM|ص|م))?$',
      caseSensitive: false,
    ).firstMatch(value.trim());
    if (match == null) throw FormatException('Invalid time', value);
    var hour = int.parse(match.group(1)!);
    final minute = int.parse(match.group(2)!);
    final period = match.group(3)?.toUpperCase();
    if (minute > 59 || (period == null ? hour > 23 : hour < 1 || hour > 12)) {
      throw FormatException('Invalid time', value);
    }
    if (period != null) {
      hour %= 12;
      if (period == 'PM' || period == 'م') hour += 12;
    }
    return DateFormat(
      pattern,
      locale,
    ).format(DateTime.utc(2000, 1, 1, hour, minute));
  }

  int inclusiveDaysBetween(DateTime from, DateTime to) =>
      daysBetween(from, to).abs() + 1;
  DateTime endOfDay(DateTime date) {
    final converted = _date(date);
    return converted.isUtc
        ? DateTime.utc(
            converted.year,
            converted.month,
            converted.day,
            23,
            59,
            59,
            999,
            999,
          )
        : DateTime(
            converted.year,
            converted.month,
            converted.day,
            23,
            59,
            59,
            999,
            999,
          );
  }

  String toApi(DateTime date) => date.toUtc().toIso8601String();
}
