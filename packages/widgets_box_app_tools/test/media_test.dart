import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/services.dart';
import 'package:widgets_box/widgets_box.dart';
import 'package:country_code_picker/country_code_picker.dart';
import 'package:widgets_box_app_tools/widgets_box_app_tools.dart';

Future<void> settleCountryPicker(WidgetTester tester) async {
  // Wait for the vendor's real bundled translation asset outside fake time.
  await tester.runAsync(
    () => rootBundle.load('packages/country_code_picker/src/i18n/en.json'),
  );
  await tester.pumpAndSettle();
}

void main() {
  // A cached asset Future must not leak between independent FakeAsync clocks.
  setUp(
    () => rootBundle.evict('packages/country_code_picker/src/i18n/en.json'),
  );
  testWidgets(
    'phone replacement uses new controller and never disposes caller controllers',
    (tester) async {
      final first = TextEditingController(text: '0501234567');
      final second = TextEditingController(text: '0551234567');
      WBPhoneNumber? number;
      Widget host(TextEditingController controller) => MaterialApp(
        locale: const Locale('en'),
        supportedLocales: WBLocalizations.supportedLocales,
        localizationsDelegates: WBLocalizations.delegates,
        home: Scaffold(
          body: WBPhoneField(
            controller: controller,
            onNumberChanged: (value) => number = value,
          ),
        ),
      );
      await tester.pumpWidget(host(first));
      await settleCountryPicker(tester);
      await tester.pumpWidget(host(second));
      await settleCountryPicker(tester);
      second.text = '0561234567';
      await tester.pump();
      tester
          .widget<CountryCodePicker>(find.byType(CountryCodePicker))
          .onChanged!(CountryCode(code: 'SA', dialCode: '+966'));
      await tester.pump();
      expect(number?.international, '+966561234567');
      expect(find.text('0561234567'), findsOneWidget);
      await tester.pumpWidget(const SizedBox());
      first.text = 'first remains owned by caller';
      second.text = 'second remains owned by caller';
      first.dispose();
      second.dispose();
    },
  );

  testWidgets('phone validation preserves ambient Arabic error direction', (
    tester,
  ) async {
    final form = GlobalKey<FormState>();
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('en'),
        supportedLocales: WBLocalizations.supportedLocales,
        localizationsDelegates: WBLocalizations.delegates,
        home: Directionality(
          textDirection: TextDirection.rtl,
          child: Scaffold(
            body: Form(
              key: form,
              child: WBPhoneField(
                title: 'رقم الجوال',
                validator: (_) => 'رقم الجوال غير صحيح',
              ),
            ),
          ),
        ),
      ),
    );
    form.currentState!.validate();
    await settleCountryPicker(tester);
    expect(
      Directionality.of(tester.element(find.text('رقم الجوال غير صحيح'))),
      TextDirection.rtl,
    );
    expect(
      tester.widget<EditableText>(find.byType(EditableText)).textDirection,
      TextDirection.ltr,
    );
    expect(
      tester.getCenter(find.byType(CountryCodePicker)).dx,
      lessThan(tester.getCenter(find.byType(EditableText)).dx),
    );
  });
  testWidgets(
    'phone country changes use visible text after programmatic edit and controller removal',
    (tester) async {
      final controller = TextEditingController(text: '0501234567');
      WBPhoneNumber? number;
      Widget host(TextEditingController? current) => MaterialApp(
        locale: const Locale('en'),
        supportedLocales: WBLocalizations.supportedLocales,
        localizationsDelegates: WBLocalizations.delegates,
        home: Scaffold(
          body: WBPhoneField(
            controller: current,
            onNumberChanged: (value) => number = value,
          ),
        ),
      );
      await tester.pumpWidget(host(controller));
      await settleCountryPicker(tester);
      controller.text = '0551234567';
      await tester.pump();
      await tester.pumpWidget(host(null));
      await settleCountryPicker(tester);
      tester
          .widget<CountryCodePicker>(find.byType(CountryCodePicker))
          .onChanged!(CountryCode(code: 'SA', dialCode: '+966'));
      await tester.pump();
      expect(find.text('0551234567'), findsOneWidget);
      expect(number?.international, '+966551234567');
      await tester.pumpWidget(const SizedBox());
      controller.text = '0501234567';
      controller.dispose();
    },
  );

  testWidgets('phone country selector stays physically left in RTL', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        locale: Locale('en'),
        supportedLocales: WBLocalizations.supportedLocales,
        localizationsDelegates: WBLocalizations.delegates,
        home: Directionality(
          textDirection: TextDirection.rtl,
          child: Scaffold(body: WBPhoneField(title: 'رقم الجوال')),
        ),
      ),
    );
    await settleCountryPicker(tester);
    final country = tester.getCenter(find.byType(CountryCodePicker));
    final editor = tester.getCenter(find.byType(EditableText));
    expect(country.dx, lessThan(editor.dx));
    expect(
      Directionality.of(tester.element(find.text('رقم الجوال'))),
      TextDirection.rtl,
    );
  });

  testWidgets('phone composes shared field and retains trunk zero for parser', (
    tester,
  ) async {
    WBPhoneNumber? parsed;
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('en'),
        supportedLocales: WBLocalizations.supportedLocales,
        localizationsDelegates: WBLocalizations.delegates,
        home: Scaffold(
          body: WBPhoneField(
            title: 'Phone',
            onNumberChanged: (number) => parsed = number,
          ),
        ),
      ),
    );
    expect(find.byType(WBTextField), findsOneWidget);
    await tester.enterText(find.byType(TextFormField), '0501234567');
    expect(parsed?.international, '+966501234567');
    expect(find.text('0501234567'), findsOneWidget);
  });

  testWidgets('missing image uses caller fallback without branding', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        locale: Locale('en'),
        supportedLocales: WBLocalizations.supportedLocales,
        localizationsDelegates: WBLocalizations.delegates,
        home: WBCachedImage(imageUrl: null, fallback: Text('Missing')),
      ),
    );
    expect(find.text('Missing'), findsOneWidget);
    expect(find.byType(Image), findsNothing);
  });
  test('phone parser preserves local trunk prefix until parsing', () {
    final number = WBPhoneNumber.parse('0501234567', countryCode: 'SA');
    expect(number?.international, '+966501234567');
    expect(WBPhoneNumber.parse('abc', countryCode: 'SA'), isNull);
  });
  test('unknown phone region returns no parsed number', () {
    expect(WBPhoneNumber.parse('0501234567', countryCode: 'unknown'), isNull);
  });
  testWidgets('powered by honors supplied label and action', (tester) async {
    var taps = 0;
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('en'),
        supportedLocales: WBLocalizations.supportedLocales,
        localizationsDelegates: WBLocalizations.delegates,
        home: Scaffold(
          body: WBPoweredBy(
            label: 'Example vendor',
            mark: const Icon(Icons.star),
            onTap: () {
              taps++;
            },
          ),
        ),
      ),
    );
    await tester.tap(find.text('Example vendor'));
    expect(taps, 1);
    expect(find.textContaining('GAIT'), findsNothing);
  });
  testWidgets(
    'lottie injection renders caller animation and respects reduced motion',
    (tester) async {
      var animate = true;
      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('en'),
          supportedLocales: WBLocalizations.supportedLocales,
          localizationsDelegates: WBLocalizations.delegates,
          home: MediaQuery(
            data: const MediaQueryData(disableAnimations: true),
            child: WBLottieProgress(
              animationBuilder: (_, value) {
                animate = value;
                return const Text('animation');
              },
            ),
          ),
        ),
      );
      expect(find.text('animation'), findsOneWidget);
      expect(animate, isFalse);
    },
  );
}
