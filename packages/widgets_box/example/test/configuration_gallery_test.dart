import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:widgets_box/widgets_box.dart';
import 'package:widgets_box_gallery/gallery/configuration_gallery.dart';
import 'package:widgets_box_gallery/gallery/gallery_strings.dart';

void main() {
  for (final arabic in [false, true]) {
    for (final dark in [false, true]) {
      testWidgets(
        'configuration example updates inheritance and keeps local override $arabic $dark',
        (t) async {
          t.view.physicalSize = const Size(390, 844);
          t.view.devicePixelRatio = 1;
          addTearDown(t.view.resetPhysicalSize);
          addTearDown(t.view.resetDevicePixelRatio);
          final s = GalleryStrings(arabic);
          await t.pumpWidget(
            MaterialApp(
              locale: Locale(arabic ? 'ar' : 'en'),
              supportedLocales: WBLocalizations.supportedLocales,
              localizationsDelegates: WBLocalizations.delegates,
              theme: ThemeData(
                colorScheme: ColorScheme.fromSeed(
                  seedColor: Colors.indigo,
                  brightness: dark ? Brightness.dark : Brightness.light,
                ),
              ),
              home: Scaffold(
                body: SingleChildScrollView(
                  child: ConfigurationGallery(strings: s),
                ),
              ),
            ),
          );
          expect(find.text(s.resolvedRadius(22)), findsNWidgets(2));
          expect(find.text(s.resolvedRadius(4)), findsOneWidget);
          await t.tap(find.byKey(const ValueKey('configuration-toggle')));
          await t.pump();
          expect(find.text(s.resolvedRadius(8)), findsNWidgets(2));
          expect(find.text(s.resolvedRadius(4)), findsOneWidget);
          final open = find.text(s.sheets).at(1);
          await t.ensureVisible(open);
          await t.pump();
          await t.tap(open);
          await t.pump();
          await t.pump(const Duration(milliseconds: 350));
          expect(find.byType(BottomSheet), findsOneWidget);
          final sheetEmail = find.byType(WBEmailField).last;
          expect(WBTheme.of(t.element(sheetEmail)).buttons!.radius, 8);
          expect(WBTheme.of(t.element(sheetEmail)).inputs!.filled, isTrue);
          final close = WBLocalizations(Locale(arabic ? 'ar' : 'en')).close;
          await t.ensureVisible(find.text(close));
          await t.pump();
          await t.tap(find.text(close).hitTestable());
          await t.pump();
          await t.pump(const Duration(milliseconds: 350));
          expect(find.byType(BottomSheet), findsNothing);
          expect(t.takeException(), isNull);
          await t.pumpWidget(const SizedBox());
        },
      );
    }
  }
}
