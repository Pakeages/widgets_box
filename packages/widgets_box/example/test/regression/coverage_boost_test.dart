import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:widgets_box/widgets_box.dart';
import 'package:widgets_box_app_tools/widgets_box_app_tools.dart';

Widget host(Widget child) => MaterialApp(home: Scaffold(body: child));

void main() {
  group('environment switcher', () {
    WBEnvironmentController controller({
      Future<void> Function(WBEnvironment)? persist,
    }) => WBEnvironmentController(
      environments: [
        WBEnvironment(
          id: 'production',
          label: 'Prod',
          baseUri: Uri.parse('https://p'),
        ),
        WBEnvironment(
          id: 'test',
          label: 'Test',
          baseUri: Uri.parse('https://t'),
        ),
      ],
      initialEnvironmentId: 'production',
      persistSelection: persist,
    );
    testWidgets('lists options, selects and invokes explicit callback', (
      tester,
    ) async {
      final env = controller();
      addTearDown(env.dispose);
      var selected = 0;
      await tester.pumpWidget(
        host(
          WBEnvironmentSwitcher(
            controller: env,
            label: 'Env',
            onSelected: (_) => selected++,
          ),
        ),
      );
      expect(find.text('Env'), findsOneWidget);
      await tester.tap(find.byType(DropdownButton<String>));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Test').last);
      await tester.pumpAndSettle();
      expect(selected, 1);
      expect(env.selected.baseUri, Uri.parse('https://t'));
    });
    testWidgets('re-selecting current environment performs no callback', (
      tester,
    ) async {
      final env = controller();
      addTearDown(env.dispose);
      var selected = 0;
      await tester.pumpWidget(
        host(
          WBEnvironmentSwitcher(
            controller: env,
            label: 'Env',
            onSelected: (_) => selected++,
          ),
        ),
      );
      await tester.tap(find.byType(DropdownButton<String>));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Prod').last);
      await tester.pumpAndSettle();
      expect(selected, 0);
      expect(env.selected.id, 'production');
    });
    testWidgets('pending persistence disables the scoped switcher', (
      tester,
    ) async {
      final gate = Completer<void>();
      final env = controller(persist: (_) => gate.future);
      addTearDown(env.dispose);
      await tester.pumpWidget(
        host(WBEnvironmentSwitcher(controller: env, label: 'Env')),
      );
      final pending = env.select('test');
      await tester.pump();
      expect(
        tester
            .widget<DropdownButton<String>>(find.byType(DropdownButton<String>))
            .onChanged,
        isNull,
      );
      gate.complete();
      await pending;
      await tester.pump();
      expect(
        tester
            .widget<DropdownButton<String>>(find.byType(DropdownButton<String>))
            .onChanged,
        isNotNull,
      );
    });
  });

  group('WBWelcome', () {
    testWidgets('renders greeting + first name', (tester) async {
      await tester.pumpWidget(
        host(
          WBWelcome(
            displayName: 'Ahmed Osman',
            reference: DateTime(2026, 8, 5, 9),
          ),
        ),
      );
      expect(find.textContaining('Ahmed'), findsOneWidget);
    });
  });

  group('WBTag', () {
    testWidgets('renders', (tester) async {
      await tester.pumpWidget(host(const WBTag(text: 'tag')));
      expect(find.text('tag'), findsOneWidget);
    });
  });

  group('WBCard branches', () {
    testWidgets('bordered / flat / media / fixed-size', (tester) async {
      await tester.pumpWidget(
        host(
          Column(
            children: [
              const WBCard(style: WBCardStyle.bordered, child: Text('b')),
              const WBCard(style: WBCardStyle.flat, child: Text('f')),
              WBCard(
                width: 120,
                height: 60,
                margin: const EdgeInsets.all(4),
                alignment: Alignment.center,
                child: const Text('sized'),
              ),
              WBCard.media(
                image: const SizedBox(width: 40, height: 40),
                status: const WBStatusBadge(label: 'S'),
                child: const Text('m'),
              ),
            ],
          ),
        ),
      );
      expect(find.text('sized'), findsOneWidget);
      expect(find.text('m'), findsOneWidget);
    });
  });

  group('WBListRow branches', () {
    testWidgets('picker / selected / bordered', (tester) async {
      await tester.pumpWidget(
        host(
          Column(
            children: [
              WBListRow.picker(label: 'Warehouse', value: 'Main', onTap: () {}),
              const WBListRow(title: 'sel', selected: true),
              const WBListRow(title: 'bordered', bordered: true),
              const WBListRow(title: 'destructive', destructive: true),
            ],
          ),
        ),
      );
      expect(find.text('Main'), findsOneWidget);
      expect(find.text('sel'), findsOneWidget);
    });
  });

  group('WBSectionHeader branches', () {
    testWidgets('leading + required + badge + upperCase + trailing', (
      tester,
    ) async {
      await tester.pumpWidget(
        host(
          Column(
            children: [
              WBSectionHeader(
                title: 'a',
                leading: const Icon(Icons.star),
                isRequired: true,
                titleBadge: const WBStatusBadge(label: '3'),
                upperCase: true,
                subtitle: 'sub',
              ),
              WBSectionHeader(
                title: 'b',
                trailing: const Icon(Icons.more_vert),
              ),
            ],
          ),
        ),
      );
      expect(find.text('A'), findsOneWidget);
      expect(find.byIcon(Icons.more_vert), findsOneWidget);
    });
  });

  group('WBDetailRow branches', () {
    testWidgets('vertical / phone / onTap / valueIcon / flex / leadingIcon', (
      tester,
    ) async {
      var taps = 0;
      await tester.pumpWidget(
        host(
          Column(
            children: [
              const WBDetailRow(
                label: 'v',
                value: 'x',
                axis: WBDetailAxis.vertical,
                emphasized: true,
              ),
              WBDetailRow(
                label: 'phone',
                value: '+20100',
                isPhone: true,
                valueIcon: Icons.phone,
                onTap: () => taps++,
                labelFlex: 2,
                valueFlex: 3,
                leadingIcon: Icons.info,
                valueColor: Colors.red,
              ),
            ],
          ),
        ),
      );
      await tester.tap(find.text('+20100'));
      expect(taps, 1);
    });
  });

  group('config equality covers all fields', () {
    test('non-identical equal + per-field differences', () {
      // Non-const so `identical` is false and every field comparison executes.
      expect(WBCardTheme(radius: 16) == WBCardTheme(radius: 16.0), isTrue);
      expect(WBCardTheme(radius: 16) == WBCardTheme(radius: 17), isFalse);
      expect(
        WBButtonTheme(radius: 8, height: 44) ==
            WBButtonTheme(radius: 8, height: 44.0),
        isTrue,
      );
      expect(
        WBInputTheme(width: 300, iconSize: 20) ==
            WBInputTheme(width: 300, iconSize: 20.0),
        isTrue,
      );
      expect(
        WBToastTheme(radius: 12, maxLines: 2) ==
            WBToastTheme(radius: 12, maxLines: 2),
        isTrue,
      );
      expect(
        WBThemeData(width: 1, height: 2) == WBThemeData(width: 1, height: 2.0),
        isTrue,
      );
      // hashCodes are stable for equal values.
      expect(
        WBCardTheme(radius: 16).hashCode,
        WBCardTheme(radius: 16).hashCode,
      );
    });
  });
}
