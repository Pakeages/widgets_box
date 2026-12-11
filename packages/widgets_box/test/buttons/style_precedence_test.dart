import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:widgets_box/widgets_box.dart';

void main() {
  testWidgets('local non-state style overrides family and Flutter styles', (
    t,
  ) async {
    await t.pumpWidget(
      MaterialApp(
        theme: ThemeData(
          elevatedButtonTheme: const ElevatedButtonThemeData(
            style: ButtonStyle(
              alignment: Alignment.centerLeft,
              animationDuration: Duration(seconds: 3),
              visualDensity: VisualDensity.compact,
            ),
          ),
        ),
        home: Scaffold(
          body: WBTheme(
            data: const WBThemeData(
              buttons: WBButtonTheme(
                style: ButtonStyle(
                  alignment: Alignment.centerRight,
                  animationDuration: Duration(seconds: 2),
                  visualDensity: VisualDensity.comfortable,
                ),
              ),
            ),
            child: WBButton(
              label: 'action',
              onPressed: () {},
              style: const ButtonStyle(
                alignment: Alignment.topCenter,
                animationDuration: Duration(milliseconds: 120),
                visualDensity: VisualDensity.standard,
              ),
            ),
          ),
        ),
      ),
    );
    final style = t.widget<ElevatedButton>(find.byType(ElevatedButton)).style!;
    expect(style.alignment, Alignment.topCenter);
    expect(style.animationDuration, const Duration(milliseconds: 120));
    expect(style.visualDensity, VisualDensity.standard);
  });

  testWidgets('partial instance labelStyle retains family typography', (
    t,
  ) async {
    await t.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: WBTheme(
            data: const WBThemeData(
              buttons: WBButtonTheme(
                labelStyle: TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            child: WBButton(
              label: 'action',
              onPressed: () {},
              labelStyle: const TextStyle(letterSpacing: 2),
            ),
          ),
        ),
      ),
    );
    final style = t
        .widget<ElevatedButton>(find.byType(ElevatedButton))
        .style!
        .textStyle!
        .resolve({})!;
    expect(style.fontSize, 23);
    expect(style.fontWeight, FontWeight.w700);
    expect(style.letterSpacing, 2);
  });

  testWidgets(
    'enabled instance colors preserve independently configured disabled colors',
    (t) async {
      await t.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: WBTheme(
              data: WBThemeData(
                buttons: WBButtonTheme(
                  disabledBackgroundColor: Colors.red,
                  disableLabelColor: Colors.orange,
                ),
              ),
              child: WBButton(
                label: 'disabled',
                backgroundColor: Colors.blue,
                foregroundColor: Colors.green,
              ),
            ),
          ),
        ),
      );
      final style = t
          .widget<ElevatedButton>(find.byType(ElevatedButton))
          .style!;
      expect(style.backgroundColor!.resolve({}), Colors.blue);
      expect(style.foregroundColor!.resolve({}), Colors.green);
      expect(
        style.backgroundColor!.resolve({WidgetState.disabled}),
        Colors.red,
      );
      expect(
        style.foregroundColor!.resolve({WidgetState.disabled}),
        Colors.orange,
      );
    },
  );

  testWidgets(
    'root dimensions have equal precedence in scope and Flutter extension',
    (t) async {
      const data = WBThemeData(radius: 20, height: 61, width: 503);
      Widget page(bool scope) => MaterialApp(
        themeAnimationDuration: Duration.zero,
        theme: ThemeData(extensions: scope ? const [] : const [data]),
        home: Scaffold(
          body: scope
              ? WBTheme(
                  data: data,
                  child: WBButton(label: 'action', onPressed: () {}),
                )
              : WBButton(label: 'action', onPressed: () {}),
        ),
      );
      Future<(double, double, BorderRadiusGeometry)> values(bool scope) async {
        await t.pumpWidget(page(scope));
        final button = t.widget<ElevatedButton>(find.byType(ElevatedButton));
        final shape =
            button.style!.shape!.resolve({})! as RoundedRectangleBorder;
        final width = t
            .widgetList<ConstrainedBox>(
              find.descendant(
                of: find.byType(WBButton),
                matching: find.byType(ConstrainedBox),
              ),
            )
            .first
            .constraints
            .maxWidth;
        return (
          width,
          button.style!.minimumSize!.resolve({})!.height,
          shape.borderRadius,
        );
      }

      final scope = await values(true);
      final extension = await values(false);
      expect(scope, extension);
      expect(scope, (503.0, 61.0, BorderRadius.circular(20)));
    },
  );
}
