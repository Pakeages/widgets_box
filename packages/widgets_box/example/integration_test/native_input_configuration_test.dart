import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgets_box/widgets_box.dart';
import 'package:widgets_box_app_tools/widgets_box_app_tools.dart';

import 'support/native_host.dart';
import 'support/native_input_actions.dart';

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  final results = <Map<String, Object?>>[];
  setUpAll(() async {
    if (Platform.isAndroid) await binding.convertFlutterSurfaceToImage();
  });
  final policies =
      <
        ({
          String name,
          bool? app,
          bool? screen,
          bool? local,
          bool? direct,
          bool allowed,
        })
      >[
        (
          name: 'default',
          app: null,
          screen: null,
          local: null,
          direct: null,
          allowed: false,
        ),
        (
          name: 'global',
          app: true,
          screen: null,
          local: null,
          direct: null,
          allowed: true,
        ),
        (
          name: 'screen',
          app: true,
          screen: false,
          local: null,
          direct: null,
          allowed: false,
        ),
        (
          name: 'local',
          app: true,
          screen: false,
          local: true,
          direct: null,
          allowed: true,
        ),
        (
          name: 'direct-block',
          app: true,
          screen: true,
          local: true,
          direct: false,
          allowed: false,
        ),
        (
          name: 'direct-allow',
          app: false,
          screen: false,
          local: false,
          direct: true,
          allowed: true,
        ),
      ];
  for (final kind in ['email', 'phone', 'password', 'confirmation']) {
    testWidgets('native $kind configuration inheritance typing and paste', (
      t,
    ) async {
      final c = TextEditingController();
      final original = await Clipboard.getData(Clipboard.kTextPlain);
      String? lastFixture;
      addTearDown(() async {
        if (lastFixture != null &&
            (await Clipboard.getData(Clipboard.kTextPlain))?.text ==
                lastFixture) {
          await Clipboard.setData(ClipboardData(text: original?.text ?? ''));
        }
        await t.pumpWidget(const SizedBox());
        c.dispose();
      });
      for (final policy in policies) {
        final config = WBInputTheme(
          allowArabicLetters: policy.local,
          radius: 8,
        );
        final Widget field = switch (kind) {
          'email' => WBEmailField(
            controller: c,
            config: config,
            allowArabicLetters: policy.direct,
          ),
          'phone' => WBPhoneField(
            controller: c,
            inputConfig: config,
            allowArabicLetters: policy.direct,
          ),
          'password' => WBPasswordField(
            controller: c,
            config: config,
            allowArabicLetters: policy.direct,
          ),
          _ => WBConfirmPasswordField(
            controller: c,
            config: config,
            password: () => 'Allowed123',
            allowArabicLetters: policy.direct,
          ),
        };
        await mount(
          t,
          WBTheme(
            data: WBThemeData(
              inputs: WBInputTheme(allowArabicLetters: policy.app),
            ),
            child: WBTheme(
              data: WBThemeData(
                inputs: WBInputTheme(allowArabicLetters: policy.screen),
              ),
              child: WBTheme(
                data: const WBThemeData(inputs: WBInputTheme(radius: 10)),
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Text('Native config QA: $kind / ${policy.name}'),
                      field,
                    ],
                  ),
                ),
              ),
            ),
          ),
          arabic: true,
          dark: true,
        );
        final input = find.byType(EditableText).last;
        await replaceViaNativeKeyboard(t, input, 'Latin123');
        expect(c.text, 'Latin123', reason: 'native input positive control');
        await replaceViaNativeKeyboard(t, input, 'Nativeعربي');
        expect(
          c.text,
          policy.allowed ? 'Nativeعربي' : 'Latin123',
          reason: policy.name,
        );
        await replaceViaNativeKeyboard(t, input, 'Latin123');
        lastFixture = 'Pasteعربي';
        await Clipboard.setData(ClipboardData(text: lastFixture));
        await pasteFromToolbar(t, input, c);
        expect(
          c.text,
          policy.allowed ? lastFixture : 'Latin123',
          reason: policy.name,
        );
        lastFixture = 'Allowed123';
        await Clipboard.setData(ClipboardData(text: lastFixture));
        await pasteFromToolbar(t, input, c);
        expect(c.text, lastFixture, reason: 'real Paste positive control');
        results.add({
          'platform': Platform.operatingSystem,
          'field': kind,
          'policy': policy.name,
          'allowsArabicLetters': policy.allowed,
          'nativeEntryVerified': true,
          'nativeClipboardVerified': true,
        });
        binding.reportData = {
          ...?binding.reportData,
          'nativeInputConfiguration': results,
        };
        FocusManager.instance.primaryFocus?.unfocus();
        await t.pump(const Duration(milliseconds: 200));
        if (policy.name == 'global' || policy.name == 'screen') {
          await capture(binding, t, 'config-$kind-${policy.name}');
        }
        expect(t.takeException(), isNull);
      }
    });
  }
}
