import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:widgets_box/src/foundation/localization/wb_localizations.dart';
import 'package:widgets_box/src/validation/wb_validators.dart';
import 'package:widgets_box/src/validation/wb_validation_messages.dart';
import 'package:widgets_box/src/formatting/wb_date_formatter.dart';
import 'package:widgets_box/src/formatting/wb_number_formatter.dart';

void main() {
  setUpAll(() async {
    await WBDateFormatter.initializeLocale("en");
    await WBDateFormatter.initializeLocale("ar");
  });
  test('messages are scoped by explicit locale and override', () {
    final ar = WBLocalizations(const Locale('ar'));
    final en = WBLocalizations(
      const Locale('en'),
      messageMapper: (key, fallback) => key == 'retry' ? 'Again' : fallback,
    );
    expect(ar.today, 'اليوم');
    expect(ar.message('no_data_found'), ar.noDataFound);
    expect(en.retry, 'Again');
    expect(ar.retry, 'إعادة المحاولة');
  });
  test('required and nonzero are separate; numbers must be finite', () {
    expect(WBValidators.required('0'), isNull);
    expect(WBValidators.nonZero('0.0')?.code, WBValidationCode.nonZero);
    expect(WBValidators.number('NaN')?.code, WBValidationCode.number);
    expect(
      WBValidators.positivePrice('-1')?.code,
      WBValidationCode.positivePrice,
    );
    expect(WBValidators.phone('+12345678'), isNull);
    expect(WBValidators.email(' person@example.com '), isNull);
    expect(WBValidators.time('09:30'), isNull);
    expect(WBValidators.time('24:00'), isNotNull);
  });
  test('composable rules and configurable password preserve whitespace', () {
    final rule = WBValidators.compose([
      WBValidators.required,
      WBValidators.email,
    ]);
    expect(rule('')?.code, WBValidationCode.required);
    expect(
      WBValidators.password(policy: const WBPasswordPolicy(minLength: 3))(
        'abc',
      ),
      isNull,
    );
    expect(WBValidators.confirmPassword(() => '        ')('        '), isNull);
    expect(
      WBValidators.confirmPassword(() => ' abc ')('abc')?.code,
      WBValidationCode.confirmPassword,
    );
    expect(
      WBValidationMessages(WBLocalizations(const Locale('en')))
          .validator(rule)('bad'),
      isNotEmpty,
    );
  });
  test('date policy preserves UTC and compares calendar dates independently of clock', () {
    final formatter = WBDateFormatter(locale: 'en', timeZone: WBTimeZone.utc);
    final date = DateTime.utc(2024, 3, 11, 1);
    expect(formatter.startOfDay(date).isUtc, isTrue);
    expect(formatter.daysBetween(DateTime.utc(2024, 3, 10, 23), date), 1);
    expect(
      formatter.dayLabel(date, reference: DateTime.utc(2024, 3, 10)),
      'Tomorrow',
    );
    expect(
      () => formatter.parseStrict('2024-02-30', pattern: 'yyyy-MM-dd'),
      throwsFormatException,
    );
  });
  test('number locale explicit and rejects trailing junk', () {
    final formatter = WBNumberFormatter(locale: 'en_US');
    expect(formatter.decimal(1234.5), '1,234.5');
    expect(formatter.parseStrict('1,234.5'), 1234.5);
    expect(() => formatter.parseStrict('12oops'), throwsFormatException);
  });
  test('time parsing and date helpers have no implicit reference clock', () {
    final formatter = WBDateFormatter(locale: 'en', timeZone: WBTimeZone.utc);
    expect(formatter.formatTime('11:30 PM'), '11:30 PM');
    expect(formatter.formatTime('12:05 ص'), '12:05 AM');
    expect(() => formatter.formatTime('24:30'), throwsFormatException);
    expect(
      formatter.inclusiveDaysBetween(
        DateTime.utc(2024, 1, 3),
        DateTime.utc(2024, 1, 1),
      ),
      3,
    );
    expect(
      formatter.endOfDay(DateTime.utc(2024, 1, 1)),
      DateTime.utc(2024, 1, 1, 23, 59, 59, 999, 999),
    );
  });
  test('calendar difference survives local spring DST midnight boundary', () {
    const formatter = WBDateFormatter(locale: 'en');
    expect(
      formatter.daysBetween(DateTime(2024, 3, 10), DateTime(2024, 3, 11)),
      1,
    );
    expect(formatter.startOfDay(DateTime(2024, 3, 11, 12)).isUtc, isFalse);
  });
  test(
    'every validation family reports stable failures and boundary cases',
    () {
      expect(WBValidators.required(null)?.code, WBValidationCode.required);
      expect(WBValidators.phone('1234567')?.code, WBValidationCode.phone);
      expect(WBValidators.phone('1234567890123')?.code, WBValidationCode.phone);
      expect(
        WBValidators.description(' abc ')?.code,
        WBValidationCode.description,
      );
      expect(WBValidators.description(' abcd '), isNull);
      expect(WBValidators.arabic('مرحبا ١٢'), isNull);
      expect(WBValidators.arabic('hello')?.code, WBValidationCode.arabic);
      expect(WBValidators.english('Hello 12'), isNull);
      expect(WBValidators.english('مرحبا')?.code, WBValidationCode.english);
      expect(WBValidators.positivePrice('9999999.99'), isNull);
      expect(
        WBValidators.positivePrice('10000000')?.code,
        WBValidationCode.positivePrice,
      );
      expect(WBValidators.number('Infinity')?.code, WBValidationCode.number);
      expect(
        WBValidators.password(
          policy: const WBPasswordPolicy(requireUppercase: true),
        )('abcdefgh')?.code,
        WBValidationCode.password,
      );
      expect(
        WBValidators.password(
          policy: const WBPasswordPolicy(requireUppercase: true),
        )('Abcdefgh'),
        isNull,
      );
    },
  );
  testWidgets('delegate scopes overrides and follows Arabic direction', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('ar'),
        supportedLocales: WBLocalizations.supportedLocales,
        localizationsDelegates: [
          WBLocalizationsDelegate(
            messageMapper: (key, fallback) =>
                key == 'retry' ? 'حاول مجددًا' : fallback,
          ),
          ...WBLocalizations.delegates,
        ],
        home: Builder(
          builder: (context) => Text(WBLocalizations.of(context).retry),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('حاول مجددًا'), findsOneWidget);
    expect(
      Directionality.of(tester.element(find.text('حاول مجددًا'))),
      TextDirection.rtl,
    );
  });
}
