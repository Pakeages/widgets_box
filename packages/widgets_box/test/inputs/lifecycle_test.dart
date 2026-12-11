import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:widgets_box/src/components/inputs/wb_text_field.dart';
import 'package:widgets_box/src/components/inputs/wb_password_field.dart';
import 'package:widgets_box/src/components/buttons/wb_button.dart';

Widget host(Widget child) => MaterialApp(home: Scaffold(body: child));
void main() {
  testWidgets('async button suppresses repeated submissions until completion', (
    t,
  ) async {
    final pending = Completer<void>();
    var calls = 0;
    await t.pumpWidget(
      host(
        WBButton(
          label: 'Save',
          onPressed: () {
            calls++;
            return pending.future;
          },
        ),
      ),
    );
    await t.tap(find.text('Save'));
    await t.pump();
    await t.tap(find.byType(WBButton));
    await t.pump();
    expect(calls, 1);
    pending.complete();
    await t.pumpAndSettle();
    await t.tap(find.text('Save'));
    expect(calls, 2);
  });
  testWidgets(
    'field uses replacement controller and leaves external resources alive',
    (t) async {
      final first = TextEditingController(text: 'first');
      final second = TextEditingController(text: 'second');
      final focus = FocusNode();
      await t.pumpWidget(
        host(WBTextField(controller: first, focusNode: focus)),
      );
      await t.pumpWidget(
        host(WBTextField(controller: second, focusNode: focus)),
      );
      expect(find.text('second'), findsOneWidget);
      await t.enterText(find.byType(TextFormField), 'edited');
      expect(second.text, 'edited');
      expect(first.text, 'first');
      await t.pumpWidget(const SizedBox());
      first.text = 'alive';
      second.text = 'alive';
      focus.requestFocus();
      first.dispose();
      second.dispose();
      focus.dispose();
      expect(t.takeException(), isNull);
    },
  );
  testWidgets(
    'LTR value preserves RTL validation direction and theme padding',
    (t) async {
      await t.pumpWidget(
        MaterialApp(
          locale: const Locale('ar'),
          home: Directionality(
            textDirection: TextDirection.rtl,
            child: Scaffold(
              body: WBTextField(
                textDirection: TextDirection.ltr,
                validator: (_) => 'خطأ',
                options: const WBInputOptions(
                  autovalidateMode: AutovalidateMode.always,
                ),
              ),
            ),
          ),
        ),
      );
      final field = t.widget<TextFormField>(find.byType(TextFormField));
      expect(
        t.widget<TextField>(find.byType(TextField)).textDirection,
        TextDirection.ltr,
      );
      expect(Directionality.of(t.element(find.text('خطأ'))), TextDirection.rtl);
      expect(field, isNotNull);
      expect(t.takeException(), isNull);
    },
  );
  testWidgets('password toggles obscure text and keeps entered value', (
    t,
  ) async {
    await t.pumpWidget(host(const WBPasswordField()));
    await t.enterText(find.byType(TextFormField), 'Test123!');
    expect(t.widget<TextField>(find.byType(TextField)).obscureText, isTrue);
    await t.tap(find.byTooltip('Show password'));
    await t.pump();
    expect(t.widget<TextField>(find.byType(TextField)).obscureText, isFalse);
    expect(find.text('Test123!'), findsOneWidget);
  });
  testWidgets(
    'composed password preserves native options during visibility toggle',
    (t) async {
      await t.pumpWidget(
        host(
          WBPasswordField(
            options: const WBInputOptions(
              autovalidateMode: AutovalidateMode.always,
              restorationId: 'password',
              textInputAction: TextInputAction.done,
            ),
            validator: (_) => 'Invalid password',
          ),
        ),
      );
      expect(find.text('Invalid password'), findsOneWidget);
      await t.tap(find.byTooltip('Show password'));
      await t.pump();
      expect(find.text('Invalid password'), findsOneWidget);
      final field = t.widget<TextField>(find.byType(TextField));
      expect(field.restorationId, 'password');
      expect(field.textInputAction, TextInputAction.done);
    },
  );
}
