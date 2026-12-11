import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/services.dart';
import 'package:widgets_box_gallery/input_policy_example.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgets_box_gallery/main.dart';

void main() {
  testWidgets('policy demo is reachable from Configuration', (t) async {
    await t.pumpWidget(const GalleryApp());
    await t.pumpAndSettle();
    final config = find.text('Configuration');
    await t.ensureVisible(config);
    await t.tap(config);
    await t.pumpAndSettle();
    expect(find.byKey(const ValueKey('policy-screen-default')), findsOneWidget);
    expect(find.byKey(const ValueKey('policy-screen-allowed')), findsOneWidget);
  });
  for (final arabic in [false, true]) {
    for (final dark in [false, true]) {
      testWidgets(
        'runnable policy example typing paste inheritance $arabic $dark',
        (t) async {
          t.view.physicalSize = const Size(390, 844);
          t.view.devicePixelRatio = 1;
          addTearDown(t.view.resetPhysicalSize);
          addTearDown(t.view.resetDevicePixelRatio);
          await t.pumpWidget(InputPolicyExampleApp(arabic: arabic, dark: dark));
          await t.pumpAndSettle();
          Finder input(String name) => find.descendant(
            of: find.byKey(ValueKey('policy-$name')),
            matching: find.byType(EditableText),
          );
          Future<void> type(String name, String value) async {
            await t.ensureVisible(input(name));
            await t.pumpAndSettle();
            await t.enterText(input(name), value);
            await t.pump();
          }

          String value(String name) =>
              t.widget<EditableText>(input(name)).controller.text;
          OutlineInputBorder border(String name) =>
              t
                      .widget<TextField>(
                        find.descendant(
                          of: find.byKey(ValueKey('policy-$name')),
                          matching: find.byType(TextField),
                        ),
                      )
                      .decoration!
                      .enabledBorder!
                  as OutlineInputBorder;
          await type('email', 'Latin123');
          await type('email', 'عربي');
          expect(value('email'), 'Latin123');
          await type('phone', '123');
          await type('phone', 'عربي');
          expect(value('phone'), '123');
          await type('password', 'عربي');
          expect(value('password'), 'عربي');
          expect(border('phone').borderRadius.topLeft.x, 12);
          expect(border('phone').borderSide.width, 1.5);
          final before = t.widget<EditableText>(input('email')).controller;
          final allowScreen = find.byKey(
            const ValueKey('policy-screen-allowed'),
          );
          await t.ensureVisible(allowScreen);
          await t.pumpAndSettle();
          await t.tap(allowScreen);
          await t.pumpAndSettle();
          expect(
            t.widget<EditableText>(input('email')).controller,
            same(before),
          );
          expect(value('email'), 'Latin123');
          expect(value('password'), 'عربي');
          await type('email', 'عربي');
          await type('phone', 'عربي');
          expect(value('email'), 'عربي');
          expect(value('phone'), 'عربي');
          await type('password', 'Latin123');
          await type('password', 'Latin123ع');
          expect(value('password'), 'Latin123');
          expect(border('phone').borderRadius.topLeft.x, 8);
          expect(border('phone').borderSide.width, 1.5);
          final messenger =
              TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
          messenger.setMockMethodCallHandler(
            SystemChannels.platform,
            (call) async => call.method == 'Clipboard.getData'
                ? {'text': 'Pasteعربي'}
                : null,
          );
          addTearDown(
            () => messenger.setMockMethodCallHandler(
              SystemChannels.platform,
              null,
            ),
          );
          for (final name in ['email', 'phone', 'password']) {
            await t.ensureVisible(input(name));
            final c = t.widget<EditableText>(input(name)).controller;
            c.selection = TextSelection(
              baseOffset: 0,
              extentOffset: c.text.length,
            );
            await t.pump();
            await t
                .state<EditableTextState>(input(name))
                .pasteText(SelectionChangedCause.toolbar);
            await t.pump();
            expect(value(name), name == 'password' ? 'Latin123' : 'Pasteعربي');
          }
          final defaults = find.byKey(const ValueKey('policy-screen-default'));
          await t.ensureVisible(defaults);
          await t.pumpAndSettle();
          await t.tap(defaults);
          await t.pumpAndSettle();
          await type('email', 'Latin123');
          await type('email', 'عربي');
          expect(value('email'), 'Latin123');
          await type('password', 'عربي');
          expect(value('password'), 'عربي');
          expect(border('phone').borderRadius.topLeft.x, 12);
          expect(t.takeException(), isNull);
        },
      );
    }
  }
  testWidgets(
    'policy example stays scrollable with enlarged Arabic at narrow width',
    (t) async {
      t.view.physicalSize = const Size(320, 640);
      t.view.devicePixelRatio = 1;
      addTearDown(t.view.resetPhysicalSize);
      addTearDown(t.view.resetDevicePixelRatio);
      await t.pumpWidget(
        const InputPolicyExampleApp(arabic: true, dark: true, scale: 1.6),
      );
      await t.pumpAndSettle();
      final allow = find.byKey(const ValueKey('policy-screen-allowed'));
      await t.ensureVisible(allow);
      await t.pumpAndSettle();
      await t.tap(allow);
      await t.pumpAndSettle();
      final password = find.byKey(const ValueKey('policy-password'));
      await t.ensureVisible(password);
      await t.pumpAndSettle();
      expect(password.hitTestable(), findsOneWidget);
      expect(t.takeException(), isNull);
    },
  );
  testWidgets('standalone example inherits system text scaling by default', (
    t,
  ) async {
    t.platformDispatcher.textScaleFactorTestValue = 1.4;
    addTearDown(t.platformDispatcher.clearTextScaleFactorTestValue);
    await t.pumpWidget(const InputPolicyExampleApp());
    await t.pumpAndSettle();
    final context = t.element(find.byKey(const ValueKey('policy-email')));
    expect(MediaQuery.textScalerOf(context).scale(10), closeTo(14, 0.001));
  });
}
