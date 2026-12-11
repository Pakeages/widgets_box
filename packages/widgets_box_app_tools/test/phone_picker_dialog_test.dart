import 'package:country_code_picker/country_code_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:widgets_box/widgets_box.dart';
import 'package:widgets_box_app_tools/widgets_box_app_tools.dart';

double contrast(Color foreground, Color background) {
  final a = Color.alphaBlend(foreground, background).computeLuminance();
  final b = background.computeLuminance();
  return (a > b ? a + .05 : b + .05) / (a > b ? b + .05 : a + .05);
}

void main() {
  for (final language in ['ar', 'en']) {
    testWidgets(
      '$language dark phone dial is readable and real country dialog selects/dismisses',
      (tester) async {
        final theme = ThemeData.dark();
        await tester.pumpWidget(
          MaterialApp(
            theme: theme,
            locale: Locale(language),
            supportedLocales: WBLocalizations.supportedLocales,
            localizationsDelegates: WBLocalizations.delegates,
            home: const Scaffold(body: WBPhoneField(title: 'Phone')),
          ),
        );
        await tester.pumpAndSettle();
        final dial = tester.widget<Text>(find.text('+966'));
        expect(
          Directionality.of(tester.element(find.text('+966'))),
          TextDirection.ltr,
        );
        final foreground =
            dial.style?.color ??
            DefaultTextStyle.of(tester.element(find.text('+966'))).style.color!;
        expect(
          contrast(foreground, theme.colorScheme.surface),
          greaterThanOrEqualTo(4.5),
        );
        await tester.tap(find.byType(CountryCodePicker));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        expect(find.byType(SelectionDialog), findsOneWidget);
        expect(
          tester
                  .widget<EditableText>(find.byType(EditableText).last)
                  .textDirection ??
              Directionality.of(tester.element(find.byType(EditableText).last)),
          TextDirection.ltr,
        );
        await tester.enterText(find.byType(EditableText).last, '+20');
        await tester.pumpAndSettle();
        final option = tester.widget<Text>(find.textContaining('+20').last);
        expect(option.data, contains(language == 'ar' ? 'مصر' : 'Egypt'));
        expect(
          contrast(option.style!.color!, theme.colorScheme.surface),
          greaterThanOrEqualTo(4.5),
        );
        await tester.tap(find.textContaining('+20').last);
        await tester.pumpAndSettle();
        expect(find.byType(SelectionDialog), findsNothing);
        expect(find.text('+20'), findsOneWidget);
        await tester.tap(find.byType(CountryCodePicker));
        await tester.pumpAndSettle();
        expect(find.byType(SelectionDialog), findsOneWidget);
        await tester.tapAt(const Offset(1, 1));
        await tester.pumpAndSettle();
        expect(find.byType(SelectionDialog), findsNothing);
        expect(tester.takeException(), isNull);
      },
    );
  }
}
