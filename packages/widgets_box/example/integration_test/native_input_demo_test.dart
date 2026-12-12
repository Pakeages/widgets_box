import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgets_box/widgets_box.dart';
import 'package:widgets_box_gallery/gallery/gallery_strings.dart';
import 'package:widgets_box_gallery/input_policy_example.dart';

import 'support/native_host.dart';
import 'support/native_input_actions.dart';

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  final results = <Map<String, Object?>>[];
  setUpAll(() async {
    if (Platform.isAndroid) await binding.convertFlutterSurfaceToImage();
  });
  for (final arabic in [false, true]) {
    testWidgets(
      'real policy demo native typing paste and scope switches $arabic',
      (t) async {
        final tag = arabic ? 'ar-dark' : 'en-light';
        final s = GalleryStrings(arabic);
        final previousHitTestPolicy =
            WidgetController.hitTestWarningShouldBeFatal;
        WidgetController.hitTestWarningShouldBeFatal = true;
        addTearDown(
          () => WidgetController.hitTestWarningShouldBeFatal =
              previousHitTestPolicy,
        );
        final originalClipboard = await Clipboard.getData(Clipboard.kTextPlain);
        String? lastFixture;
        addTearDown(() async {
          if (lastFixture != null &&
              (await Clipboard.getData(Clipboard.kTextPlain))?.text ==
                  lastFixture) {
            await Clipboard.setData(
              ClipboardData(text: originalClipboard?.text ?? ''),
            );
          }
          await t.pumpWidget(const SizedBox());
        });
        await t.pumpWidget(const SizedBox());
        await t.pumpWidget(InputPolicyExampleApp(arabic: arabic, dark: arabic));
        await t.pump(const Duration(milliseconds: 500));
        Finder input(String name) => find.descendant(
          of: find.byKey(ValueKey('policy-$name')),
          matching: find.byType(EditableText),
        );
        TextEditingController controller(String name) =>
            t.widget<EditableText>(input(name)).controller;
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
        for (final mode in ['application', 'screen', 'application-again']) {
          final screenAllows = mode == 'screen';
          if (mode != 'application') {
            final oldControllers = {
              for (final name in ['email', 'phone', 'password'])
                name: controller(name),
            };
            final oldValues = {
              for (final name in oldControllers.keys)
                name: controller(name).text,
            };
            await visibleTap(
              t,
              find.byKey(
                ValueKey(
                  screenAllows
                      ? 'policy-screen-allowed'
                      : 'policy-screen-default',
                ),
              ),
            );
            await t.pump(const Duration(milliseconds: 400));
            expect(
              find.text(
                screenAllows ? s.policyAllowedHint : s.policyDefaultHint,
              ),
              findsOneWidget,
            );
            for (final name in oldControllers.keys) {
              expect(controller(name), same(oldControllers[name]));
              expect(
                controller(name).text,
                oldValues[name],
                reason: 'scope change must preserve existing text, including Arabic',
              );
            }
          }
          expect(border('email').borderRadius.topLeft.x, 12);
          expect(border('email').borderSide.width, 1.5);
          expect(border('password').borderRadius.topLeft.x, 12);
          expect(border('password').borderSide.width, 1.5);
          expect(border('phone').borderRadius.topLeft.x, screenAllows ? 8 : 12);
          expect(border('phone').borderSide.width, 1.5);
          for (final name in ['email', 'phone', 'password']) {
            final allowed = name == 'password' ? !screenAllows : screenAllows;
            final editable = input(name);
            final c = controller(name);
            final baseline = name == 'phone'
                ? '01234567890'
                : name == 'email'
                ? 'qa@example.com'
                : 'Latin12345';
            await replaceViaNativeKeyboard(t, editable, baseline);
            expect(c.text, baseline, reason: 'native input positive control');
            await nativeType(t, 'ع');
            expect(
              c.text,
              allowed ? '$baselineع' : baseline,
              reason: '$mode $name single Arabic character',
            );
            await replaceViaNativeKeyboard(t, editable, baseline);
            await replaceViaNativeKeyboard(t, editable, 'Mixedعربي123');
            expect(
              c.text,
              allowed ? 'Mixedعربي123' : baseline,
              reason: '$mode $name mixed native replacement',
            );
            await replaceViaNativeKeyboard(t, editable, baseline);
            lastFixture = 'Pasteعربي123';
            await Clipboard.setData(ClipboardData(text: lastFixture));
            expect(
              (await Clipboard.getData(Clipboard.kTextPlain))?.text ==
                  lastFixture,
              isTrue,
            );
            await pasteFromToolbar(t, editable, c);
            expect(
              c.text,
              allowed ? lastFixture : baseline,
              reason: '$mode $name actual clipboard Paste',
            );
            lastFixture = name == 'phone'
                ? '01112345678'
                : name == 'email'
                ? 'next@example.com'
                : 'Pasted12345';
            await Clipboard.setData(ClipboardData(text: lastFixture));
            await pasteFromToolbar(t, editable, c);
            expect(c.text, lastFixture, reason: 'valid Paste positive control');
            // Leave Arabic in an allowed field to prove a subsequent scope
            // change preserves committed values instead of silently clearing them.
            if (allowed) {
              await replaceViaNativeKeyboard(t, editable, 'باقي123');
              expect(c.text, 'باقي123');
            }
            results.add({
              'platform': Platform.operatingSystem,
              'locale': arabic ? 'ar' : 'en',
              'mode': mode,
              'field': name,
              'allowsArabicLetters': allowed,
              'nativePositiveControl': true,
              'individualArabicVerified': true,
              'mixedNativeEditVerified': true,
              'realClipboardVerified': true,
              'validPasteVerified': true,
              if (mode != 'application') 'controllerAndTextPreserved': true,
              'geometryInheritanceVerified': true,
            });
            binding.reportData = {
              ...?binding.reportData,
              'nativeInputDemo': results,
            };
          }
          if (mode == 'application') {
            final password = input('password');
            expect(t.widget<EditableText>(password).obscureText, isTrue);
            await visibleTap(
              t,
              find.byTooltip(
                WBLocalizations.of(t.element(password)).showPassword,
              ),
            );
            expect(t.widget<EditableText>(password).obscureText, isFalse);
          } else {
            expect(
              t.widget<EditableText>(input('password')).obscureText,
              isFalse,
            );
          }
          FocusManager.instance.primaryFocus?.unfocus();
          await t.pump(const Duration(milliseconds: 400));
          await t.ensureVisible(
            find.byKey(
              ValueKey(
                screenAllows
                    ? 'policy-screen-allowed'
                    : 'policy-screen-default',
              ),
            ),
          );
          await t.pump(const Duration(milliseconds: 300));
          await capture(binding, t, 'demo-$tag-$mode');
          expect(t.takeException(), isNull);
        }
      },
    );
  }
}
