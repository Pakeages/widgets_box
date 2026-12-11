import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:widgets_box/widgets_box.dart';

void main() {
  testWidgets(
    'nested sparse scopes inherit family fields, tokens and isolate siblings',
    (t) async {
      late WBThemeData nested, sibling;
      await t.pumpWidget(
        MaterialApp(
          theme: ThemeData(
            extensions: const [
              WBThemeData(
                radius: 17,
                inputs: WBInputTheme(borderWidth: 3),
                buttons: WBButtonTheme(
                  height: 60,
                  disableLabelColor: Colors.red,
                ),
                tokens: WBTokens(gap: 19, cardPadding: EdgeInsets.all(21)),
              ),
            ],
          ),
          home: WBTheme(
            data: const WBThemeData(buttons: WBButtonTheme(radius: 0)),
            child: Column(
              children: [
                WBTheme(
                  data: const WBThemeData(
                    tokens: WBTokens(gap: 0),
                    inputs: WBInputTheme(fillColor: Colors.blue),
                  ),
                  child: Builder(
                    builder: (c) {
                      nested = WBTheme.of(c);
                      return const SizedBox();
                    },
                  ),
                ),
                Builder(
                  builder: (c) {
                    sibling = WBTheme.of(c);
                    return const SizedBox();
                  },
                ),
              ],
            ),
          ),
        ),
      );
      expect(nested.radius, 17);
      expect(nested.buttons!.height, 60);
      expect(nested.buttons!.radius, 0);
      expect(nested.buttons!.disableLabelColor, Colors.red);
      expect(nested.inputs!.borderWidth, 3);
      expect(nested.inputs!.fillColor, Colors.blue);
      expect(nested.tokens.gap, 0);
      expect(nested.tokens.cardPadding, const EdgeInsets.all(21));
      expect(sibling.tokens.gap, 19);
      expect(sibling.inputs!.fillColor, isNull);
    },
  );
  testWidgets('constant scoped child receives parent theme updates', (t) async {
    late StateSetter update;
    var radius = 10.0;
    late WBThemeData result;
    final scoped = WBTheme(
      data: const WBThemeData(inputs: WBInputTheme(borderWidth: 2)),
      child: Builder(
        builder: (c) {
          result = WBTheme.of(c);
          return const SizedBox();
        },
      ),
    );
    await t.pumpWidget(
      StatefulBuilder(
        builder: (_, setState) {
          update = setState;
          return MaterialApp(
            themeAnimationDuration: Duration.zero,
            theme: ThemeData(extensions: [WBThemeData(radius: radius)]),
            home: scoped,
          );
        },
      ),
    );
    expect(result.radius, 10);
    update(() => radius = 22);
    await t.pump();
    expect(result.radius, 22);
    expect(result.inputs!.borderWidth, 2);
  });
  testWidgets('scope above MaterialApp still inherits its package extension', (
    t,
  ) async {
    late WBThemeData result;
    await t.pumpWidget(
      WBTheme(
        data: const WBThemeData(inputs: WBInputTheme(fillColor: Colors.red)),
        child: MaterialApp(
          theme: ThemeData(
            extensions: const [
              WBThemeData(inputs: WBInputTheme(borderWidth: 4), radius: 23),
            ],
          ),
          home: Builder(
            builder: (context) {
              result = WBTheme.of(context);
              return const SizedBox();
            },
          ),
        ),
      ),
    );
    expect(result.radius, 23);
    expect(result.inputs!.borderWidth, 4);
    expect(result.inputs!.fillColor, Colors.red);
  });
}
