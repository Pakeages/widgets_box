import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:widgets_box/widgets_box.dart';
import 'package:widgets_box_gallery/gallery/configuration_gallery.dart';
import 'package:widgets_box_gallery/gallery/gallery_strings.dart';

import 'native_host.dart';

void registerConfigurationCase(IntegrationTestWidgetsFlutterBinding binding) {
  testWidgets(
    'native configuration inheritance updates and reaches scoped sheet',
    (t) async {
      const s = GalleryStrings(true);
      await mount(
        t,
        const SingleChildScrollView(child: ConfigurationGallery(strings: s)),
        arabic: true,
        dark: true,
      );
      expect(find.text(s.resolvedRadius(22)), findsNWidgets(2));
      await visibleTap(t, find.byKey(const ValueKey('configuration-toggle')));
      expect(find.text(s.resolvedRadius(8)), findsNWidgets(2));
      expect(find.text(s.resolvedRadius(4)), findsOneWidget);
      await visibleTap(t, find.text(s.sheets).at(1));
      await until(t, () => find.byType(BottomSheet).evaluate().isNotEmpty);
      final field = find.byType(WBEmailField).last;
      expect(WBTheme.of(t.element(field)).buttons!.radius, 8);
      final input = find.descendant(
        of: field,
        matching: find.byType(TextFormField),
      );
      await visibleTap(t, input);
      await t.enterText(input, 'configuration@example.com');
      await capture(binding, t, 'configuration-sheet-ar-dark');
      await visibleTap(
        t,
        find.text(WBLocalizations.of(t.element(field)).close),
      );
      await until(t, () => find.byType(BottomSheet).evaluate().isEmpty);
      expect(t.takeException(), isNull);
      await t.pumpWidget(const SizedBox());
    },
  );
}
