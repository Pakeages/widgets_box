import 'package:flutter/services.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgets_box_gallery/input_policy_example.dart';

import '../integration_test/support/native_input_actions.dart';

void main() {
  testWidgets(
    'Paste toolbar supports repeated mixed Arabic pastes in a scrolling form',
    (t) async {
      final previousHitTestPolicy =
          WidgetController.hitTestWarningShouldBeFatal;
      WidgetController.hitTestWarningShouldBeFatal = true;
      addTearDown(
        () => WidgetController.hitTestWarningShouldBeFatal =
            previousHitTestPolicy,
      );
      t.view.physicalSize = const Size(390, 640);
      t.view.devicePixelRatio = 1;
      t.view.viewInsets = const FakeViewPadding(bottom: 260);
      addTearDown(t.view.resetPhysicalSize);
      addTearDown(t.view.resetDevicePixelRatio);
      addTearDown(t.view.resetViewInsets);
      var clipboard = 'Pasteعربي123';
      final messenger =
          TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
      messenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
        if (call.method == 'Clipboard.hasStrings') return {'value': true};
        if (call.method == 'Clipboard.getData') return {'text': clipboard};
        return null;
      });
      addTearDown(
        () => messenger.setMockMethodCallHandler(SystemChannels.platform, null),
      );
      await t.pumpWidget(const InputPolicyExampleApp(arabic: true, dark: true));
      await t.pumpAndSettle();
      final allow = find.byKey(const ValueKey('policy-screen-allowed'));
      await t.ensureVisible(allow);
      await t.tap(allow);
      await t.pumpAndSettle();
      final input = find.descendant(
        of: find.byKey(const ValueKey('policy-email')),
        matching: find.byType(EditableText),
      );
      final c = t.widget<EditableText>(input).controller;
      await t.enterText(input, 'qa@example.com');
      await t.pumpAndSettle();
      await pasteFromToolbar(t, input, c);
      expect(c.text, clipboard);
      clipboard = 'next@example.com';
      await pasteFromToolbar(t, input, c);
      expect(c.text, clipboard);
      expect(t.takeException(), isNull);
      await t.pumpWidget(const SizedBox());
    },
    skip: kIsWeb,
  );
}
