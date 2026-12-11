import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgets_box/widgets_box.dart';
import 'package:widgets_box_app_tools/widgets_box_app_tools.dart';

void main() {
  testWidgets(
    'phone rejects Arabic letters but retains digits and caller controller',
    (t) async {
      final c = TextEditingController();
      addTearDown(c.dispose);
      final changes = <String>[];
      await t.pumpWidget(
        MaterialApp(
          supportedLocales: WBLocalizations.supportedLocales,
          localizationsDelegates: WBLocalizations.delegates,
          home: Scaffold(
            body: WBPhoneField(controller: c, onChanged: changes.add),
          ),
        ),
      );
      final input = find.descendant(
        of: find.byType(WBPhoneField),
        matching: find.byType(EditableText),
      );
      await t.enterText(input, '01012345678');
      await t.enterText(input, '010عرب12345678');
      expect(c.text, '01012345678');
      expect(changes, ['01012345678']);
      final messenger =
          TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
      messenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
        if (call.method == 'Clipboard.getData') return {'text': '010محمد123'};
        return null;
      });
      addTearDown(
        () => messenger.setMockMethodCallHandler(SystemChannels.platform, null),
      );
      c.selection = TextSelection(baseOffset: 0, extentOffset: c.text.length);
      await t.pump();
      await t
          .state<EditableTextState>(input)
          .pasteText(SelectionChangedCause.toolbar);
      await t.pump();
      expect(c.text, '01012345678');
      await t.enterText(input, '٠١٠١٢٣٤٥٦٧٨');
      expect(c.text, '٠١٠١٢٣٤٥٦٧٨');
      expect(t.takeException(), isNull);
      await t.pumpWidget(const SizedBox());
      c.text = 'still owned by caller';
    },
  );
  testWidgets('phone explicit opt-out keeps the input policy caller-owned', (
    t,
  ) async {
    final c = TextEditingController();
    addTearDown(c.dispose);
    await t.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: WBPhoneField(controller: c, allowArabicLetters: true),
        ),
      ),
    );
    await t.enterText(
      find.descendant(
        of: find.byType(WBPhoneField),
        matching: find.byType(EditableText),
      ),
      'عربي',
    );
    expect(c.text, 'عربي');
    await t.pumpWidget(const SizedBox());
  });
}
