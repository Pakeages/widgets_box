import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgets_box/widgets_box.dart';

Widget field(
  String kind,
  TextEditingController controller, {
  WBInputOptions options = const WBInputOptions(),
  bool? allowArabicLetters,
  WBInputTheme? config,
}) => switch (kind) {
  'email' => WBEmailField(
    controller: controller,
    options: options,
    config: config,
    allowArabicLetters: allowArabicLetters,
  ),
  'password' => WBPasswordField(
    controller: controller,
    options: options,
    config: config,
    allowArabicLetters: allowArabicLetters,
  ),
  _ => WBConfirmPasswordField(
    controller: controller,
    password: () => 'Keep !123',
    options: options,
    config: config,
    allowArabicLetters: allowArabicLetters,
  ),
};
Widget host(Widget child, {bool? application, bool? screen}) => MaterialApp(
  theme: ThemeData(
    extensions: [
      WBThemeData(inputs: WBInputTheme(allowArabicLetters: application)),
    ],
  ),
  supportedLocales: WBLocalizations.supportedLocales,
  localizationsDelegates: WBLocalizations.delegates,
  home: Scaffold(
    body: WBTheme(
      data: WBThemeData(inputs: WBInputTheme(allowArabicLetters: screen)),
      child: WBTheme(
        data: const WBThemeData(inputs: WBInputTheme(radius: 9)),
        child: child,
      ),
    ),
  ),
);
void main() {
  test('Arabic policy merges sparsely and participates in theme identity', () {
    const allowed = WBInputTheme(allowArabicLetters: true, radius: 12);
    expect(
      allowed.merge(const WBInputTheme(radius: 3)).allowArabicLetters,
      true,
    );
    final blocked = allowed.copyWith(allowArabicLetters: false);
    expect(blocked.allowArabicLetters, false);
    expect(blocked.radius, 12);
    expect(blocked, isNot(allowed));
    expect(const WBInputTheme().allowArabicLetters, isNull);
  });
  testWidgets('screen policy remains isolated from sibling fields', (t) async {
    final local = TextEditingController(), sibling = TextEditingController();
    addTearDown(local.dispose);
    addTearDown(sibling.dispose);
    await t.pumpWidget(
      host(
        Column(
          children: [
            WBTheme(
              data: const WBThemeData(
                inputs: WBInputTheme(allowArabicLetters: true),
              ),
              child: WBEmailField(controller: local),
            ),
            WBEmailField(controller: sibling),
          ],
        ),
        application: false,
      ),
    );
    final fields = find.byType(EditableText);
    await t.enterText(fields.at(0), 'عربي');
    await t.enterText(fields.at(1), 'عربي');
    expect(local.text, 'عربي');
    expect(sibling.text, isEmpty);
    await t.pumpWidget(const SizedBox());
  });
  testWidgets(
    'allowing policy preserves an explicitly installed caller guard',
    (t) async {
      final c = TextEditingController();
      addTearDown(c.dispose);
      await t.pumpWidget(
        host(
          WBEmailField(
            controller: c,
            options: const WBInputOptions(
              inputFormatters: [WBNoArabicLettersFormatter()],
            ),
          ),
          application: true,
        ),
      );
      await t.enterText(find.byType(EditableText), 'عربي');
      expect(c.text, isEmpty);
      await t.pumpWidget(const SizedBox());
    },
  );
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
          name: 'default',
          app: null,
          screen: null,
          config: null,
          direct: null,
          allowed: false,
        ),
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
          name: 'local config allows',
          app: false,
          screen: false,
          config: true,
          direct: null,
          allowed: true,
        ),
        (
          name: 'local config blocks',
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
  for (final kind in ['email', 'password', 'confirmation']) {
    for (final policy in cases) {
      testWidgets('$kind policy ${policy.name} applies to typing and paste', (
        t,
      ) async {
        final c = TextEditingController();
        addTearDown(c.dispose);
        await t.pumpWidget(
          host(
            field(
              kind,
              c,
              config: WBInputTheme(
                allowArabicLetters: policy.config,
                radius: 4,
              ),
              allowArabicLetters: policy.direct,
            ),
            application: policy.app,
            screen: policy.screen,
          ),
        );
        final input = find.byType(EditableText);
        await t.enterText(input, 'Latin123');
        await t.enterText(input, 'Latin123عربي');
        expect(c.text, policy.allowed ? 'Latin123عربي' : 'Latin123');
        await t.enterText(input, 'Latin123');
        final messenger =
            TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
        messenger.setMockMethodCallHandler(
          SystemChannels.platform,
          (call) async =>
              call.method == 'Clipboard.getData' ? {'text': 'Pasteعربي'} : null,
        );
        addTearDown(
          () =>
              messenger.setMockMethodCallHandler(SystemChannels.platform, null),
        );
        c.selection = TextSelection(baseOffset: 0, extentOffset: c.text.length);
        await t.pump();
        await t
            .state<EditableTextState>(input)
            .pasteText(SelectionChangedCause.toolbar);
        await t.pump();
        expect(c.text, policy.allowed ? 'Pasteعربي' : 'Latin123');
        expect(t.takeException(), isNull);
        await t.pumpWidget(const SizedBox());
      });
    }
    testWidgets(
      '$kind updates a constant child without rewriting existing text',
      (t) async {
        final c = TextEditingController();
        final setting = ValueNotifier(true);
        addTearDown(c.dispose);
        addTearDown(setting.dispose);
        await t.pumpWidget(
          ValueListenableBuilder<bool>(
            valueListenable: setting,
            child: field(kind, c),
            builder: (_, allowed, child) => host(child!, application: allowed),
          ),
        );
        final input = find.byType(EditableText);
        await t.enterText(input, 'عربي');
        expect(c.text, 'عربي');
        setting.value = false;
        await t.pumpAndSettle();
        expect(c.text, 'عربي');
        await t.enterText(input, 'Latin123');
        await t.enterText(input, 'Latin123ع');
        expect(c.text, 'Latin123');
        setting.value = true;
        await t.pumpAndSettle();
        await t.enterText(input, 'عربي');
        expect(c.text, 'عربي');
        await t.pumpWidget(const SizedBox());
      },
    );
  }
  testWidgets(
    'global input policy leaves ordinary Arabic text entry available',
    (t) async {
      await t.pumpWidget(host(const WBTextField(), application: false));
      await t.enterText(find.byType(EditableText), 'محمد');
      expect(find.text('محمد'), findsOneWidget);
    },
  );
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
