import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgets_box/widgets_box.dart';
import 'package:widgets_box_app_tools/widgets_box_app_tools.dart';

import 'support/native_host.dart';

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  final results = <Map<String, Object?>>[];
  setUpAll(() async {
    if (Platform.isAndroid) await binding.convertFlutterSurfaceToImage();
  });
  for (final arabic in [false, true]) {
    for (final kind in ['email', 'phone', 'password', 'confirmation']) {
      testWidgets(
        'OS text entry and real clipboard reject Arabic $kind $arabic',
        (t) async {
          final c = TextEditingController();
          addTearDown(() async {
            await t.pumpWidget(const SizedBox());
            c.dispose();
          });
          final changes = <String>[];
          final tag = '$kind-${arabic ? 'ar-dark' : 'en-light'}';
          final originalClipboard = await Clipboard.getData(
            Clipboard.kTextPlain,
          );
          String? lastFixture;
          addTearDown(() async {
            if (lastFixture != null &&
                (await Clipboard.getData(Clipboard.kTextPlain))?.text ==
                    lastFixture) {
              await Clipboard.setData(
                ClipboardData(text: originalClipboard?.text ?? ''),
              );
            }
          });
          final field = switch (kind) {
            'email' => WBEmailField(
              title: 'Email QA',
              controller: c,
              onChanged: changes.add,
            ),
            'phone' => WBPhoneField(
              title: 'Phone QA',
              controller: c,
              onChanged: changes.add,
            ),
            'password' => WBPasswordField(
              title: 'Password QA',
              controller: c,
              onChanged: changes.add,
            ),
            _ => WBConfirmPasswordField(
              title: 'Confirmation QA',
              controller: c,
              password: () => 'Latin12345',
            ),
          };
          await mount(
            t,
            SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text('Native input QA: $tag'),
                    const WBGap.lg(),
                    field,
                  ],
                ),
              ),
            ),
            arabic: arabic,
            dark: arabic,
          );
          final editable = find.byType(EditableText).last;
          await visibleTap(t, editable);
          final baseline = kind == 'email'
              ? 'qa@example.com'
              : kind == 'phone'
              ? '01012345678'
              : 'Latin12345';
          await replaceViaNativeKeyboard(t, editable, baseline);
          expect(
            c.text,
            baseline,
            reason: 'OS positive control proves the input path is active',
          );
          // Single characters use the native keyboard entry point as well.
          for (final letter in ['ع', 'ر', 'ب', 'ي']) {
            await nativeType(t, letter);
            expect(c.text, baseline, reason: 'typed Arabic letter is rejected');
          }
          await replaceViaNativeKeyboard(t, editable, '$baselineعربي');
          expect(
            c.text,
            baseline,
            reason: 'Arabic OS input must reject the entire edit',
          );
          expect(changes.any((v) => v.contains('عربي')), isFalse);

          lastFixture = 'Newعربي123';
          await Clipboard.setData(ClipboardData(text: lastFixture));
          expect(
            (await Clipboard.getData(Clipboard.kTextPlain))?.text,
            lastFixture,
          );
          await pasteFromToolbar(t, editable, c);
          expect(
            c.text,
            baseline,
            reason:
                'native clipboard mixed paste must preserve the original value',
          );

          lastFixture = kind == 'email'
              ? 'next@example.com'
              : kind == 'phone'
              ? '01112345678'
              : 'NextLatin123';
          await Clipboard.setData(ClipboardData(text: lastFixture));
          await pasteFromToolbar(t, editable, c);
          expect(
            c.text,
            lastFixture,
            reason: 'allowed paste proves Paste was really invoked',
          );
          final isPassword = kind == 'password' || kind == 'confirmation';
          if (isPassword) {
            expect(t.widget<EditableText>(editable).obscureText, isTrue);
            await visibleTap(
              t,
              find.byTooltip(
                WBLocalizations.of(t.element(editable)).showPassword,
              ),
            );
            expect(t.widget<EditableText>(editable).obscureText, isFalse);
            await replaceViaNativeKeyboard(t, editable, '$lastFixtureع');
            expect(c.text, lastFixture);
          }
          FocusManager.instance.primaryFocus?.unfocus();
          await t.pump(const Duration(milliseconds: 300));
          await capture(binding, t, 'policy-$tag');
          results.add({
            'platform': Platform.operatingSystem,
            'field': kind,
            'locale': arabic ? 'ar' : 'en',
            'osTextPositiveControl': true,
            'osArabicRejected': true,
            'individualArabicLettersRejected': true,
            'realClipboardArabicRejected': true,
            'toolbarAllowedPaste': true,
            if (isPassword) 'passwordToggleRetainsGuard': true,
          });
          binding.reportData = {
            ...?binding.reportData,
            'nativeInputPolicy': results,
          };
          expect(t.takeException(), isNull);
          await t.pumpWidget(const SizedBox());
        },
      );
    }
  }
}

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
