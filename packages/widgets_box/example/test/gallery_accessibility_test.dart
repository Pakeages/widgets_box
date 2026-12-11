import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:widgets_box/widgets_box.dart';
import 'package:widgets_box_gallery/gallery/components_gallery.dart';
import 'package:widgets_box_gallery/gallery/gallery_strings.dart';

void main() {
  for (final arabic in [false, true]) {
    for (final brightness in Brightness.values) {
      testWidgets(
        'component gallery contrast and touch targets ar=$arabic theme=${brightness.name}',
        (t) async {
          t.view.physicalSize = const Size(390, 1800);
          t.view.devicePixelRatio = 1;
          addTearDown(t.view.resetPhysicalSize);
          addTearDown(t.view.resetDevicePixelRatio);
          final semantics = t.ensureSemantics();

          try {
            await t.pumpWidget(
              MaterialApp(
                locale: Locale(arabic ? 'ar' : 'en'),
                supportedLocales: WBLocalizations.supportedLocales,
                localizationsDelegates: WBLocalizations.delegates,
                theme: ThemeData(
                  colorScheme: ColorScheme.fromSeed(
                    seedColor: Colors.blue,
                    brightness: brightness,
                  ),
                ),
                home: Scaffold(
                  body: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: ComponentsGallery(strings: GalleryStrings(arabic)),
                    ),
                  ),
                ),
              ),
            );
            await t.pumpAndSettle();
            await expectLater(t, meetsGuideline(textContrastGuideline));
            await expectLater(t, meetsGuideline(iOSTapTargetGuideline));
            expect(t.takeException(), isNull);
          } finally {
            semantics.dispose();
          }
        },
      );
    }
  }
}
