import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/intl.dart';
import 'package:widgets_box/widgets_box.dart';

void main() {
  testWidgets(
    'amount display follows context locale instead of a cached global locale',
    (t) async {
      Widget host(String locale) => MaterialApp(
        locale: Locale(locale),
        supportedLocales: const [Locale('en'), Locale('ar'), Locale('de')],
        localizationsDelegates: WBLocalizations.delegates,
        home: Builder(
          builder: (context) => Scaffold(
            body: Column(
              children: [
                const WBAmountText(amount: 1234.5),
                Text(WBLocalizations.of(context).retry),
              ],
            ),
          ),
        ),
      );
      await Intl.withLocale('en_US', () async {
        await t.pumpWidget(host('en'));
        await t.pumpAndSettle();
        expect(find.text('1,234.5'), findsOneWidget);
        await t.pumpWidget(host('ar'));
        await t.pumpAndSettle();
        expect(find.text('1,234.5'), findsOneWidget);
        await t.pumpWidget(host('de'));
        await t.pumpAndSettle();
        expect(find.text('1.234,5'), findsOneWidget);
        expect(find.text('Retry'), findsOneWidget);
      });
    },
  );
}
