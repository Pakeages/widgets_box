import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:widgets_box_app_tools/widgets_box_app_tools.dart';

WBEnvironment environment(String id) => WBEnvironment(
  id: id,
  label: id,
  baseUri: Uri.parse('https://$id.example.com'),
);

class InfoSource implements WBAppInfoSource {
  InfoSource(this.result);
  final Future<WBAppInfo> result;
  @override
  Future<WBAppInfo> read() => result;
}

void main() {
  test('environment scopes do not share selection or persistence', () async {
    final first = WBEnvironmentController(
      environments: [environment('a'), environment('b')],
      initialEnvironmentId: 'a',
    );
    final second = WBEnvironmentController(
      environments: [environment('a'), environment('b')],
      initialEnvironmentId: 'a',
    );
    expect(await first.select('b'), isTrue);
    expect(first.selected.id, 'b');
    expect(second.selected.id, 'a');
    expect(first.allowReleaseSwitching, isFalse);
    expect(
      () => first.environments.add(environment('c')),
      throwsUnsupportedError,
    );
    first.dispose();
    second.dispose();
  });
  testWidgets('version completion after disposal is harmless', (tester) async {
    final pending = Completer<WBAppInfo>();
    await tester.pumpWidget(
      MaterialApp(home: WBAppVersion(source: InfoSource(pending.future))),
    );
    await tester.pumpWidget(const SizedBox());
    pending.completeError(StateError('late plugin error'));
    await tester.pump();
    expect(tester.takeException(), isNull);
  });
  testWidgets('installed package metadata is visible', (tester) async {
    PackageInfo.setMockInitialValues(
      appName: 'Support host',
      packageName: 'example.support.host',
      version: '2.4.0',
      buildNumber: '42',
      buildSignature: '',
    );
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: WBAppVersion())),
    );
    await tester.pumpAndSettle();
    expect(find.text('2.4.0 (42)'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  test('environment rejects ambiguous or unsafe endpoints', () {
    expect(
      () => WBEnvironment(
        id: '',
        label: 'Test',
        baseUri: Uri.parse('https://example.com'),
      ),
      throwsArgumentError,
    );
    expect(
      () => WBEnvironment(
        id: 'test',
        label: 'Test',
        baseUri: Uri.parse('ftp://example.com'),
      ),
      throwsArgumentError,
    );
    expect(
      () => WBEnvironment(
        id: 'test',
        label: 'Test',
        baseUri: Uri.parse('https://user:secret@example.com'),
      ),
      throwsArgumentError,
    );
  });
  test('failed persistence preserves selected environment', () async {
    final controller = WBEnvironmentController(
      environments: [environment('a'), environment('b')],
      initialEnvironmentId: 'a',
      persistSelection: (_) async => throw StateError('disk'),
    );
    expect(await controller.select('b'), isFalse);
    expect(controller.selected.id, 'a');
    expect(controller.error, isA<StateError>());
    controller.dispose();
  });
  test(
    'selection suppresses concurrent requests and ignores disposed completion',
    () async {
      final pending = Completer<void>();
      final controller = WBEnvironmentController(
        environments: [environment('a'), environment('b')],
        initialEnvironmentId: 'a',
        persistSelection: (_) => pending.future,
      );
      final first = controller.select('b');
      expect(await controller.select('a'), isFalse);
      controller.dispose();
      pending.complete();
      expect(await first, isFalse);
      expect(controller.selected.id, 'a');
    },
  );
  testWidgets('failed selection restores controlled dropdown value', (
    tester,
  ) async {
    final controller = WBEnvironmentController(
      environments: [environment('a'), environment('b')],
      initialEnvironmentId: 'a',
      persistSelection: (_) async => throw StateError('disk'),
    );
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: WBEnvironmentSwitcher(
            controller: controller,
            label: 'Environment',
          ),
        ),
      ),
    );
    await tester.tap(find.byType(DropdownButton<String>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('b').last);
    await tester.pumpAndSettle();
    final dropdown = tester.widget<DropdownButton<String>>(
      find.byType(DropdownButton<String>),
    );
    expect(dropdown.value, 'a');
    await tester.pumpWidget(const SizedBox());
    controller.dispose();
  });
  testWidgets('replaced version source does not display stale completion', (
    tester,
  ) async {
    final old = Completer<WBAppInfo>();
    await tester.pumpWidget(
      MaterialApp(home: WBAppVersion(source: InfoSource(old.future))),
    );
    await tester.pumpWidget(
      MaterialApp(
        home: WBAppVersion(
          source: InfoSource(
            Future.value(
              const WBAppInfo(
                appName: 'App',
                packageName: 'app',
                version: '2.0',
                buildNumber: '2',
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    expect(find.text('2.0 (2)'), findsOneWidget);
    old.complete(
      const WBAppInfo(
        appName: 'App',
        packageName: 'app',
        version: '1.0',
        buildNumber: '1',
      ),
    );
    await tester.pump();
    expect(find.text('1.0 (1)'), findsNothing);
  });
  testWidgets(
    'version plugin failure renders supplied error and may dispose safely',
    (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: WBAppVersion(
            source: ThrowingInfoSource(),
            errorBuilder: (_, error) => const Text('Unavailable'),
          ),
        ),
      );
      await tester.pump();
      expect(find.text('Unavailable'), findsOneWidget);
      await tester.pumpWidget(const SizedBox());
      expect(tester.takeException(), isNull);
    },
  );
}

class ThrowingInfoSource implements WBAppInfoSource {
  @override
  Future<WBAppInfo> read() async => throw StateError('unavailable');
}
