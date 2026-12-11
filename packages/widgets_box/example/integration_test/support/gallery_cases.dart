import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:widgets_box/widgets_box.dart';
import 'package:widgets_box_gallery/main.dart';
import 'package:widgets_box_gallery/gallery/gallery_strings.dart';

import 'native_host.dart';

Future<void> openGallery(WidgetTester tester, bool arabic, bool dark) async {
  await tester.pumpWidget(const SizedBox());
  // Wall-clock toast expiry is covered by widget tests. Keep its native
  // visibility assertion independent of host scheduling pauses.
  await tester.pumpWidget(
    const WBTheme(
      data: WBThemeData(
        tokens: WBTokens(),
        cards: WBCardTheme(radius: 16),
        toasts: WBToastTheme(duration: Duration(minutes: 2)),
      ),
      child: GalleryApp(),
    ),
  );
  await tester.pump(const Duration(milliseconds: 300));
  if (arabic) await visibleTap(tester, find.text('العربية'));
  if (dark) {
    await visibleTap(tester, find.text(arabic ? 'الوضع الفاتح' : 'Light mode'));
  }
}

void registerGalleryCases(IntegrationTestWidgetsFlutterBinding binding) {
  for (final arabic in [false, true]) {
    for (final dark in [false, true]) {
      final tag = '${arabic ? 'ar' : 'en'}-${dark ? 'dark' : 'light'}';
      final s = GalleryStrings(arabic);
      final words = WBLocalizations(Locale(arabic ? 'ar' : 'en'));
      testWidgets('native gallery input, password, PIN and toast $tag', (
        t,
      ) async {
        await openGallery(t, arabic, dark);
        final email = find.descendant(
          of: find.byType(WBEmailField),
          matching: find.byType(TextFormField),
        );
        await visibleTap(t, email);
        await t.enterText(email, 'person@example.com');
        final password = find.descendant(
          of: find.byType(WBPasswordField),
          matching: find.byType(TextFormField),
        );
        await visibleTap(t, password);
        await t.enterText(password, 'NativeQa123!');
        await visibleTap(t, find.byTooltip(words.showPassword));
        final edit = t.widget<EditableText>(
          find.descendant(
            of: find.byType(WBPasswordField),
            matching: find.byType(EditableText),
          ),
        );
        expect(edit.obscureText, isFalse);
        expect(edit.controller.text, 'NativeQa123!');
        final pin = find.descendant(
          of: find.byType(WBPinField),
          matching: find.byType(TextField),
        );
        await visibleTap(t, pin);
        await t.enterText(pin, '654321');
        expect(t.widget<TextField>(pin).controller!.text, '654321');
        FocusManager.instance.primaryFocus?.unfocus();
        await t.pump(const Duration(milliseconds: 300));
        await capture(binding, t, 'inputs-$tag');
        await visibleTap(t, find.text(s.save));
        expect(find.text(s.saved), findsOneWidget);
        expect(t.takeException(), isNull);
        await t.pumpWidget(const SizedBox());
      });
      testWidgets(
        'native sheet keyboard entry and platform confirmation $tag',
        (t) async {
          var confirmed = false;
          await mount(
            t,
            Builder(
              builder: (context) => Column(
                children: [
                  WBButton(
                    label: s.sheets,
                    onPressed: () => WBSheets.show<void>(
                      context,
                      title: s.sheetTitle,
                      builder: (sheet) => SingleChildScrollView(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            WBEmailField(title: s.email),
                            WBButton(
                              label: words.close,
                              onPressed: () => Navigator.of(sheet).pop(),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  WBButton(
                    label: s.details,
                    onPressed: () async {
                      confirmed = await WBDialogs.confirm(
                        context,
                        title: s.content,
                      );
                    },
                  ),
                ],
              ),
            ),
            arabic: arabic,
            dark: dark,
          );
          await visibleTap(t, find.text(s.sheets));
          await until(t, () => find.text(s.sheetTitle).evaluate().isNotEmpty);
          final email = find.byType(TextFormField);
          await visibleTap(t, email);
          await t.enterText(email, 'native-sheet@example.com');
          expect(find.text('native-sheet@example.com'), findsOneWidget);
          await capture(binding, t, 'sheet-$tag');
          await visibleTap(t, find.text(words.close));
          await until(t, () => find.text(s.sheetTitle).evaluate().isEmpty);
          await visibleTap(t, find.text(s.details));
          await until(t, () => find.text(words.confirm).evaluate().isNotEmpty);
          await visibleTap(t, find.text(words.confirm));
          await until(t, () => confirmed);
          expect(t.takeException(), isNull);
          await t.pumpWidget(const SizedBox());
        },
      );
      testWidgets('native loading empty error retry retained content $tag', (
        t,
      ) async {
        await openGallery(t, arabic, dark);
        await visibleTap(t, find.text(s.states));
        await visibleTap(t, find.text(s.error));
        await until(t, () => find.text(s.errorMessage).evaluate().isNotEmpty);
        await visibleTap(t, find.text(words.retry));
        await until(t, () => find.text(s.item).evaluate().length == 2);
        await visibleTap(t, find.text(s.refresh));
        expect(find.text(s.refreshMessage), findsOneWidget);
        expect(find.text(s.item), findsNWidgets(2));
        await visibleTap(t, find.text(s.loading));
        expect(
          t
              .widget<WBStateView<List<int>>>(
                find.byType(WBStateView<List<int>>),
              )
              .state
              .kind,
          WBViewStateKind.loading,
        );
        if (arabic && dark) await capture(binding, t, 'loading-$tag');
        await visibleTap(t, find.text(s.empty));
        expect(find.text(words.noDataFound), findsOneWidget);
        expect(t.takeException(), isNull);
        await t.pumpWidget(const SizedBox());
      });
    }
  }
}
