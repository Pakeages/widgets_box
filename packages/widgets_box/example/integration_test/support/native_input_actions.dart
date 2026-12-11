import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'native_host.dart';

// Calls the real UIKit keyboard recipient / Android InputConnection in the
// debug gallery host. Never simulates TextInputClient or writes controller text.
Future<void> nativeType(WidgetTester t, String text) async {
  final accepted = await const MethodChannel('widgets_box.qa/native_input')
      .invokeMethod<bool>('insertText', text);
  expect(accepted, isTrue, reason: 'native keyboard recipient must be focused');
  await t.pump(const Duration(milliseconds: 200));
}

Future<void> replaceViaNativeKeyboard(
  WidgetTester t,
  Finder input,
  String candidate,
) async {
  await visibleTap(t, input);
  final controller = t.widget<EditableText>(input).controller;
  controller.selection = TextSelection(
    baseOffset: 0,
    extentOffset: controller.text.length,
  );
  await t.pump(const Duration(milliseconds: 200));
  await nativeType(t, candidate);
}

Future<void> pasteFromToolbar(
  WidgetTester t,
  Finder input,
  TextEditingController controller,
) async {
  await visibleTap(t, input);
  await t.longPress(input);
  await t.pump(const Duration(milliseconds: 300));
  controller.selection = TextSelection(
    baseOffset: 0,
    extentOffset: controller.text.length,
  );
  await t.pump(const Duration(milliseconds: 100));
  final paste = MaterialLocalizations.of(t.element(input)).pasteButtonLabel;
  await until(
    t,
    () => find.text(paste).hitTestable().evaluate().isNotEmpty,
    reason: 'actual adaptive Paste menu is visible',
  );
  await visibleTap(t, find.text(paste).hitTestable().last);
}
