import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgets_box/widgets_box.dart';

Widget field(
  String kind,
  TextEditingController controller, {
  WBInputOptions options = const WBInputOptions(),
  bool allowArabicLetters = false,
}) => switch (kind) {
  'email' => WBEmailField(
    controller: controller,
    options: options,
    allowArabicLetters: allowArabicLetters,
  ),
  'password' => WBPasswordField(
    controller: controller,
    options: options,
    allowArabicLetters: allowArabicLetters,
  ),
  _ => WBConfirmPasswordField(
    controller: controller,
    password: () => 'Keep !123',
    options: options,
    allowArabicLetters: allowArabicLetters,
  ),
};
Widget host(Widget child) => MaterialApp(
  supportedLocales: WBLocalizations.supportedLocales,
  localizationsDelegates: WBLocalizations.delegates,
  home: Scaffold(body: child),
);
void main() {
  for (final kind in ['email', 'password', 'confirmation']) {
    testWidgets(
      '$kind rejects Arabic typing and mixed clipboard paste without altering existing value',
      (t) async {
        final c = TextEditingController();
        addTearDown(c.dispose);
        await t.pumpWidget(host(field(kind, c)));
        final editable = find.byType(EditableText);
        await t.enterText(editable, 'Keep !123');
        await t.enterText(editable, 'Keep !123ع');
        expect(c.text, 'Keep !123');
        final messenger =
            TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
        messenger.setMockMethodCallHandler(SystemChannels.platform, (
          call,
        ) async {
          if (call.method == 'Clipboard.getData') {
            return {'text': 'NewمرحباPassword!'};
          }
          return null;
        });
        addTearDown(
          () =>
              messenger.setMockMethodCallHandler(SystemChannels.platform, null),
        );
        c.selection = TextSelection(baseOffset: 0, extentOffset: c.text.length);
        await t.pump();
        await t
            .state<EditableTextState>(editable)
            .pasteText(SelectionChangedCause.toolbar);
        await t.pump();
        expect(c.text, 'Keep !123');
        expect(t.takeException(), isNull);
      },
    );
  }
  testWidgets('ordinary text inputs still accept Arabic names', (t) async {
    await t.pumpWidget(host(const WBTextField()));
    await t.enterText(find.byType(EditableText), 'محمد أحمد');
    expect(find.text('محمد أحمد'), findsOneWidget);
  });
  testWidgets(
    'caller formatters remain active and cannot inject Arabic after the guard',
    (t) async {
      final c = TextEditingController();
      addTearDown(c.dispose);
      final injected = TextInputFormatter.withFunction(
        (oldValue, newValue) => newValue.copyWith(text: '${newValue.text}ع'),
      );
      await t.pumpWidget(
        host(
          field(
            'password',
            c,
            options: WBInputOptions(inputFormatters: [injected]),
          ),
        ),
      );
      await t.enterText(find.byType(EditableText), 'secret');
      expect(c.text, isEmpty);
    },
  );
  for (final kind in ['email', 'password', 'confirmation']) {
    testWidgets('$kind can explicitly support existing Unicode credentials', (
      t,
    ) async {
      final c = TextEditingController();
      addTearDown(c.dispose);
      await t.pumpWidget(host(field(kind, c, allowArabicLetters: true)));
      await t.enterText(find.byType(EditableText), 'باسورد !123');
      expect(c.text, 'باسورد !123');
    });
  }
  testWidgets('programmatic credentials are not rewritten on mount', (t) async {
    final c = TextEditingController(text: 'كلمة قديمة');
    addTearDown(c.dispose);
    await t.pumpWidget(host(field('password', c)));
    expect(c.text, 'كلمة قديمة');
    await t.enterText(find.byType(EditableText), 'NewAscii!123');
    expect(c.text, 'NewAscii!123');
  });
}
