import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:widgets_box/src/foundation/theme/wb_theme.dart';
import 'package:widgets_box/src/components/inputs/wb_text_field.dart';

void main() {
  testWidgets(
    'scoped theme overrides Flutter extension without losing defaults',
    (tester) async {
      late WBThemeData resolved;
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(extensions: const [WBThemeData(radius: 18)]),
          home: Builder(
            builder: (context) {
              resolved = WBTheme.of(context);
              return const SizedBox();
            },
          ),
        ),
      );
      expect(resolved.radius, 18);
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(extensions: const [WBThemeData(radius: 18)]),
          home: WBTheme(
            data: const WBThemeData(radius: 12),
            child: Builder(
              builder: (context) {
                resolved = WBTheme.of(context);
                return const SizedBox();
              },
            ),
          ),
        ),
      );
      expect(resolved.radius, 12);
      expect(resolved.tokens.controlMinHeight, greaterThanOrEqualTo(44));
    },
  );
  testWidgets(
    'input family resolves borders and spacing while local decoration wins',
    (t) async {
      Widget page(InputDecoration? decoration) => MaterialApp(
        home: Scaffold(
          body: WBTheme(
            data: const WBThemeData(
              inputs: WBInputTheme(
                radius: 12,
                borderColor: Colors.red,
                focusedBorderColor: Colors.blue,
                borderWidth: 2,
                contentPadding: EdgeInsets.all(14),
              ),
            ),
            child: WBTextField(decoration: decoration),
          ),
        ),
      );
      await t.pumpWidget(page(null));
      var d = t.widget<TextField>(find.byType(TextField)).decoration!;
      expect(d.enabledBorder!.borderSide.color, Colors.red);
      expect(d.focusedBorder!.borderSide.color, Colors.blue);
      expect(d.enabledBorder!.borderSide.width, 2);
      expect(d.contentPadding, const EdgeInsets.all(14));
      await t.pumpWidget(
        page(
          const InputDecoration(
            contentPadding: EdgeInsets.all(20),
            border: UnderlineInputBorder(),
          ),
        ),
      );
      d = t.widget<TextField>(find.byType(TextField)).decoration!;
      expect(d.contentPadding, const EdgeInsets.all(20));
      expect(d.border, isA<UnderlineInputBorder>());
    },
  );
}
