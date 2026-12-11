import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:widgets_box/widgets_box.dart';
import 'package:widgets_box_app_tools/widgets_box_app_tools.dart';

void main() {
  const dates = WBDateFormatter(locale: 'en_US', timeZone: WBTimeZone.utc);
  group('explicit date formatting and parsing', () {
    test('formats supported patterns exactly', () {
      final date = DateTime.utc(2023, 11, 3, 11);
      for (final entry in {
        'yyyy': '2023',
        'dd/MM/yyyy': '03/11/2023',
        'HH:mm': '11:00',
        'MMM': 'Nov',
      }.entries) {
        expect(dates.format(date, pattern: entry.key), entry.value);
      }
    });
    test('invalid and overflowing dates are rejected', () {
      for (final input in ['not-a-date', '', '31/02/2023']) {
        expect(
          () => dates.parseStrict(input, pattern: 'dd/MM/yyyy'),
          throwsFormatException,
        );
      }
    });
    test('timezone conversion uses the supplied UTC policy', () {
      final date = DateTime.parse('2023-11-04T00:30:00+03:00');
      expect(
        dates.format(date, pattern: 'yyyy-MM-dd HH:mm'),
        '2023-11-03 21:30',
      );
      expect(dates.startOfDay(date), DateTime.utc(2023, 11, 3));
    });
    test('strict parsing honors UTC policy', () {
      expect(
        dates.parseStrict('03/11/2023', pattern: 'dd/MM/yyyy'),
        DateTime.utc(2023, 11, 3),
      );
    });
    test('formats both 12h and 24h clock inputs without current clock', () {
      expect(dates.formatTime('11:00 PM'), '11:00 PM');
      expect(dates.formatTime('12:00 AM', pattern: 'HH:mm'), '00:00');
      expect(dates.formatTime('13:30'), '01:30 PM');
      expect(() => dates.formatTime('nope'), throwsFormatException);
      expect(() => dates.formatTime('25:70'), throwsFormatException);
    });
    test('inclusive duration includes both endpoints and reverse ranges', () {
      expect(
        dates.inclusiveDaysBetween(
          DateTime.utc(2023, 11, 1),
          DateTime.utc(2023, 11, 3),
        ),
        3,
      );
      expect(
        dates.inclusiveDaysBetween(
          DateTime.utc(2023, 11, 3),
          DateTime.utc(2023, 11, 1),
        ),
        3,
      );
    });
    test('day labels use explicit reference and deterministic fallback', () {
      final reference = DateTime.utc(2023, 11, 3);
      expect(dates.dayLabel(reference, reference: reference), 'Today');
      expect(
        dates.dayLabel(DateTime.utc(2023, 11, 2), reference: reference),
        'Yesterday',
      );
      expect(
        dates.dayLabel(DateTime.utc(2023, 11, 4), reference: reference),
        'Tomorrow',
      );
      expect(
        dates.dayLabel(
          DateTime.utc(2023, 11, 8),
          reference: reference,
          pattern: 'yyyy-MM-dd',
        ),
        '2023-11-08',
      );
    });
    test('daysBetween ignores time-of-day', () {
      expect(
        dates.daysBetween(
          DateTime.utc(2023, 11, 1, 23),
          DateTime.utc(2023, 11, 4, 1),
        ),
        3,
      );
    });
    test('day boundaries and API output preserve complete precision', () {
      final d = DateTime.utc(2023, 11, 3, 15, 30);
      expect(dates.startOfDay(d), DateTime.utc(2023, 11, 3));
      expect(
        dates.endOfDay(d),
        DateTime.utc(2023, 11, 3, 23, 59, 59, 999, 999),
      );
      expect(dates.toApi(d), '2023-11-03T15:30:00.000Z');
    });
  });
  group('phone / initials / separators', () {
    test(
      'phone parsing requires explicit country and rejects invalid input',
      () {
        expect(
          WBPhoneNumber.parse(
            '+201000000000',
            countryCode: 'EG',
          )?.international,
          '+201000000000',
        );
        expect(
          WBPhoneNumber.parse('01000000000', countryCode: 'EG')?.countryCode,
          'EG',
        );
        expect(WBPhoneNumber.parse('', countryCode: 'EG'), isNull);
        expect(WBPhoneNumber.parse('abc', countryCode: 'EG'), isNull);
      },
    );
    test('initials takes up to two leading letters, uppercased', () {
      expect('ahmed osman'.initials, 'AO');
      expect('ahmed'.initials, 'A');
      expect(''.initials, '');
      expect('  spaced   name '.initials, 'SN');
    });
    test('list separated inserts between items only', () {
      final out = <Widget>[
        const Text('a'),
        const Text('b'),
        const Text('c'),
      ].separated(separator: const Divider());
      expect(out.length, 5);
      expect(out[1], isA<Divider>());
    });
  });
  group('WBHexColor', () {
    test('parses 6- and 8-digit and shorthand, guards junk', () {
      expect(WBHexColor('#FF0000').toARGB32(), 0xFFFF0000);
      expect(WBHexColor('80FF0000').toARGB32(), 0x80FF0000);
      expect(WBHexColor('#0F0').toARGB32(), 0xFF00FF00);
      expect(WBHexColor(null).toARGB32(), 0xFFFFFFFF);
      expect(WBHexColor('zzz').toARGB32(), 0xFFFFFFFF);
      expect(WBHexColor.toHexString(const Color(0xFF112233)), 'ff112233');
    });
  });

  group('WBDebouncer', () {
    testWidgets('runs the latest action after the delay', (tester) async {
      final d = WBDebouncer(milliseconds: 50);
      var calls = 0;
      d.run(() => calls++);
      d.run(() => calls++); // cancels the first
      await tester.pump(const Duration(milliseconds: 80));
      expect(calls, 1);
      d.dispose();
    });

    testWidgets('cancel prevents the pending action', (tester) async {
      final d = WBDebouncer(milliseconds: 30);
      var calls = 0;
      d.run(() => calls++);
      d.cancel();
      await tester.pump(const Duration(milliseconds: 60));
      expect(calls, 0);
    });

    testWidgets('disposed debouncer never invokes pending callback', (
      tester,
    ) async {
      var calls = 0;
      final debouncer = WBDebouncer(milliseconds: 20);
      debouncer.run(() => calls++);
      debouncer.dispose();
      await tester.pump(const Duration(milliseconds: 40));
      expect(calls, 0);
    });
  });

  group('config classes', () {
    test('WBThemeData.defaults are populated', () {
      const d = WBThemeData.defaults;
      expect(d.width, isNull);
      expect(d.height, isNull);
      expect(d.radius, isNull);
      expect(d.tokens.controlMinHeight, 44);
      expect(d.tokens.radius, 8);
    });

    test('value equality + hashCode', () {
      expect(
        const WBButtonTheme(radius: 8) == const WBButtonTheme(radius: 8),
        isTrue,
      );
      expect(
        const WBButtonTheme(radius: 8).hashCode,
        const WBButtonTheme(radius: 8).hashCode,
      );
      expect(
        const WBInputTheme(fillColor: Color(0xFF111111)) ==
            const WBInputTheme(fillColor: Color(0xFF111111)),
        isTrue,
      );
      expect(
        const WBToastTheme(maxLines: 2) == const WBToastTheme(maxLines: 3),
        isFalse,
      );
      expect(
        const WBCardTheme(radius: 16) == const WBCardTheme(radius: 16),
        isTrue,
      );
      expect(
        const WBThemeData(width: 1) == const WBThemeData(width: 2),
        isFalse,
      );
      expect(
        const WBThemeData(width: 1).hashCode,
        const WBThemeData(width: 1).hashCode,
      );
    });

    testWidgets('provider yields defaults with no ancestor', (tester) async {
      late WBThemeData resolved;
      await tester.pumpWidget(
        MaterialApp(
          home: Builder(
            builder: (context) {
              resolved = WBTheme.of(context);
              return const SizedBox();
            },
          ),
        ),
      );
      expect(resolved.radius, isNull);
      expect(resolved.tokens.radius, 8);
    });

    testWidgets('provider yields the supplied config', (tester) async {
      late WBThemeData resolved;
      await tester.pumpWidget(
        WBTheme(
          data: const WBThemeData(radius: 99),
          child: Builder(
            builder: (context) {
              resolved = WBTheme.of(context);
              return const SizedBox();
            },
          ),
        ),
      );
      expect(resolved.radius, 99);
    });
  });

  group('scoped environments', () {
    WBEnvironment environment(String id) =>
        WBEnvironment(id: id, label: id, baseUri: Uri.parse('https://api.$id'));
    test('environment carries validated explicit properties', () {
      final prod = environment('production');
      expect(prod.id, 'production');
      expect(prod.baseUri, Uri.parse('https://api.production'));
      expect(
        () => WBEnvironment(
          id: '',
          label: 'x',
          baseUri: Uri.parse('https://api'),
        ),
        throwsArgumentError,
      );
    });
    test('empty configuration and missing selection are rejected', () {
      expect(
        () => WBEnvironmentController(
          environments: [],
          initialEnvironmentId: 'production',
        ),
        throwsArgumentError,
      );
      expect(
        () => WBEnvironmentController(
          environments: [environment('production')],
          initialEnvironmentId: 'missing',
        ),
        throwsArgumentError,
      );
    });
    test('controllers have independent initial selections', () {
      final envs = [environment('production'), environment('test')];
      final a = WBEnvironmentController(
        environments: envs,
        initialEnvironmentId: 'production',
      );
      final b = WBEnvironmentController(
        environments: envs,
        initialEnvironmentId: 'test',
      );
      addTearDown(a.dispose);
      addTearDown(b.dispose);
      expect(a.selected.id, 'production');
      expect(b.selected.id, 'test');
    });
    test('selection persists and changes scoped base URI', () async {
      String? persisted;
      final controller = WBEnvironmentController(
        environments: [environment('production'), environment('test')],
        initialEnvironmentId: 'production',
        persistSelection: (e) async => persisted = e.id,
      );
      addTearDown(controller.dispose);
      expect(await controller.select('test'), isTrue);
      expect(persisted, 'test');
      expect(controller.selected.baseUri, Uri.parse('https://api.test'));
    });
    test('unknown selection preserves initial value', () async {
      final controller = WBEnvironmentController(
        environments: [environment('production')],
        initialEnvironmentId: 'production',
      );
      addTearDown(controller.dispose);
      await expectLater(controller.select('ghost'), throwsArgumentError);
      expect(controller.selected.id, 'production');
    });
  });

  group('WBAppRestarter', () {
    testWidgets('remounts the subtree on restart', (tester) async {
      var initCount = 0;
      late BuildContext inner;
      await tester.pumpWidget(
        MaterialApp(
          home: WBAppRestarter(
            child: _Probe(onInit: () => initCount++, onBuild: (c) => inner = c),
          ),
        ),
      );
      expect(initCount, 1);
      WBAppRestarter.restart(inner);
      await tester.pump();
      expect(initCount, 2);
    });
  });
}

class _Probe extends StatefulWidget {
  final VoidCallback onInit;
  final void Function(BuildContext) onBuild;
  const _Probe({required this.onInit, required this.onBuild});

  @override
  State<_Probe> createState() => _ProbeState();
}

class _ProbeState extends State<_Probe> {
  @override
  void initState() {
    super.initState();
    widget.onInit();
  }

  @override
  Widget build(BuildContext context) {
    widget.onBuild(context);
    return const SizedBox();
  }
}
