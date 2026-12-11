import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:widgets_box/widgets_box.dart';
import 'package:widgets_box_app_tools/widgets_box_app_tools.dart';

Widget _host(Widget child) => MaterialApp(
  home: Scaffold(body: Center(child: child)),
);

void main() {
  group('WBCard', () {
    testWidgets('renders its child', (tester) async {
      await tester.pumpWidget(_host(const WBCard(child: Text('content'))));
      expect(find.text('content'), findsOneWidget);
    });

    testWidgets('is tappable when onTap is provided', (tester) async {
      var tapped = 0;
      await tester.pumpWidget(
        _host(WBCard(onTap: () => tapped++, child: const Text('tap me'))),
      );
      await tester.tap(
        find.descendant(
          of: find.byType(WBCard),
          matching: find.byType(InkWell),
        ),
      );
      expect(tapped, 1);
    });

    testWidgets('overlays the status widget', (tester) async {
      await tester.pumpWidget(
        _host(const WBCard(status: Text('PAID'), child: Text('invoice'))),
      );
      expect(find.text('PAID'), findsOneWidget);
      expect(find.text('invoice'), findsOneWidget);
    });

    testWidgets('places leading before the child in a row', (tester) async {
      await tester.pumpWidget(
        _host(
          const WBCard(leading: Icon(Icons.star), child: Text('with leading')),
        ),
      );
      expect(find.byIcon(Icons.star), findsOneWidget);
      expect(find.text('with leading'), findsOneWidget);
    });

    testWidgets('reads radius from WBCardTheme, local override wins', (
      tester,
    ) async {
      await tester.pumpWidget(
        WBTheme(
          data: const WBThemeData(cards: WBCardTheme(radius: 24)),
          child: _host(const WBCard(child: Text('x'))),
        ),
      );
      BorderRadiusGeometry? radius() =>
          (tester
                      .widget<Container>(
                        find
                            .descendant(
                              of: find.byType(WBCard),
                              matching: find.byType(Container),
                            )
                            .first,
                      )
                      .decoration
                  as BoxDecoration)
              .borderRadius;
      expect(radius(), BorderRadius.circular(24));
      await tester.pumpWidget(
        WBTheme(
          data: const WBThemeData(cards: WBCardTheme(radius: 24)),
          child: _host(const WBCard(radius: 12, child: Text('x'))),
        ),
      );
      expect(radius(), BorderRadius.circular(12));
    });
  });

  group('WBEnvironmentController', () {
    WBEnvironmentController configured() => WBEnvironmentController(
      environments: [
        WBEnvironment(
          id: 'production',
          label: 'Production',
          baseUri: Uri.parse('https://api.prod'),
        ),
        WBEnvironment(
          id: 'test',
          label: 'Test',
          baseUri: Uri.parse('https://api.test'),
        ),
      ],
      initialEnvironmentId: 'production',
    );
    test('defaults to configured initial environment', () {
      final env = configured();
      addTearDown(env.dispose);
      expect(env.selected.baseUri, Uri.parse('https://api.prod'));
    });
    test('select switches only the active scoped controller', () async {
      final env = configured();
      final other = configured();
      addTearDown(env.dispose);
      addTearDown(other.dispose);
      await env.select('test');
      expect(env.selected.baseUri, Uri.parse('https://api.test'));
      expect(other.selected.id, 'production');
    });
  });

  group('WBHexColor', () {
    test(
      'falls back to opaque white on malformed input instead of throwing',
      () {
        expect(WBHexColor('not-a-color').toARGB32(), 0xFFFFFFFF);
        expect(WBHexColor('').toARGB32(), 0xFFFFFFFF);
      },
    );

    test('parses #RRGGBB and 3-digit shorthand', () {
      expect(WBHexColor('#FF0000').toARGB32(), 0xFFFF0000);
      expect(WBHexColor('#F00').toARGB32(), 0xFFFF0000);
    });
  });
}
