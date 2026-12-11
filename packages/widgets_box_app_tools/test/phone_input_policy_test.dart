import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgets_box/widgets_box.dart';
import 'package:widgets_box_app_tools/widgets_box_app_tools.dart';

void main() {
  final cases =
      <
        ({
          String name,
          bool? app,
          bool? screen,
          bool? config,
          bool? direct,
          bool allowed,
        })
      >[
        (
          name: 'inherit app',
          app: true,
          screen: null,
          config: null,
          direct: null,
          allowed: true,
        ),
        (
          name: 'screen allows',
          app: false,
          screen: true,
          config: null,
          direct: null,
          allowed: true,
        ),
        (
          name: 'screen blocks',
          app: true,
          screen: false,
          config: null,
          direct: null,
          allowed: false,
        ),
        (
          name: 'local allows',
          app: false,
          screen: false,
          config: true,
          direct: null,
          allowed: true,
        ),
        (
          name: 'local blocks',
          app: true,
          screen: true,
          config: false,
          direct: null,
          allowed: false,
        ),
        (
          name: 'direct allows',
          app: false,
          screen: false,
          config: false,
          direct: true,
          allowed: true,
        ),
        (
          name: 'direct blocks',
          app: true,
          screen: true,
          config: true,
          direct: false,
          allowed: false,
        ),
      ];
  for (final policy in cases) {
    testWidgets('phone policy ${policy.name} applies to typing and paste', (
      t,
    ) async {
      final c = TextEditingController();
      addTearDown(c.dispose);
      await t.pumpWidget(
        MaterialApp(
          theme: ThemeData(
            extensions: [
              WBThemeData(inputs: WBInputTheme(allowArabicLetters: policy.app)),
            ],
          ),
          home: Scaffold(
            body: WBTheme(
              data: WBThemeData(
                inputs: WBInputTheme(allowArabicLetters: policy.screen),
              ),
              child: WBTheme(
                data: const WBThemeData(inputs: WBInputTheme(radius: 9)),
                child: WBPhoneField(
                  controller: c,
                  allowArabicLetters: policy.direct,
                  inputConfig: WBInputTheme(
                    allowArabicLetters: policy.config,
                    radius: 4,
                  ),
                ),
              ),
            ),
          ),
        ),
      );
      final input = find.byType(EditableText);
      await t.enterText(input, '123');
      await t.enterText(input, '123عربي');
      expect(c.text, policy.allowed ? '123عربي' : '123');
      await t.enterText(input, '123');
      final messenger =
          TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
      messenger.setMockMethodCallHandler(
        SystemChannels.platform,
        (call) async =>
            call.method == 'Clipboard.getData' ? {'text': '456عربي'} : null,
      );
      addTearDown(
        () => messenger.setMockMethodCallHandler(SystemChannels.platform, null),
      );
      c.selection = TextSelection(baseOffset: 0, extentOffset: c.text.length);
      await t.pump();
      await t
          .state<EditableTextState>(input)
          .pasteText(SelectionChangedCause.toolbar);
      await t.pump();
      expect(c.text, policy.allowed ? '456عربي' : '123');
      expect(t.takeException(), isNull);
      await t.pumpWidget(const SizedBox());
    });
  }
  testWidgets('phone inherits live changes without rewriting its controller', (
    t,
  ) async {
    final c = TextEditingController();
    final setting = ValueNotifier(true);
    addTearDown(c.dispose);
    addTearDown(setting.dispose);
    await t.pumpWidget(
      ValueListenableBuilder<bool>(
        valueListenable: setting,
        child: WBPhoneField(controller: c),
        builder: (_, allowed, child) => MaterialApp(
          theme: ThemeData(
            extensions: [
              WBThemeData(inputs: WBInputTheme(allowArabicLetters: allowed)),
            ],
          ),
          home: Scaffold(body: child),
        ),
      ),
    );
    final input = find.byType(EditableText);
    await t.enterText(input, 'عربي');
    expect(c.text, 'عربي');
    setting.value = false;
    await t.pumpAndSettle();
    expect(c.text, 'عربي');
    await t.enterText(input, '123');
    await t.enterText(input, '123ع');
    expect(c.text, '123');
    setting.value = true;
    await t.pumpAndSettle();
    await t.enterText(input, 'عربي');
    expect(c.text, 'عربي');
    await t.pumpWidget(const SizedBox());
  });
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
