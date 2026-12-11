import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:widgets_box_app_tools/src/environment/wb_environment.dart';
import 'package:widgets_box_app_tools/src/environment/wb_environment_controller.dart';

void main() {
  test(
    'shared selection lock covers post-commit callback and reentrant requests',
    () async {
      final controller = WBEnvironmentController(
        environments: [
          for (final id in ['a', 'b', 'c'])
            WBEnvironment(
              id: id,
              label: id,
              baseUri: Uri.parse('https://$id.example.com'),
            ),
        ],
        initialEnvironmentId: 'a',
      );
      final pending = Completer<void>();
      final entered = Completer<void>();
      final first = controller.select(
        'b',
        onSelected: (environment) async {
          expect(environment.id, 'b');
          expect(controller.selected.id, 'b');
          expect(await controller.select('c'), isFalse);
          entered.complete();
          await pending.future;
        },
      );
      await entered.future;
      expect(controller.isSelecting, isTrue);
      expect(await controller.select('a'), isFalse);
      pending.complete();
      expect(await first, isTrue);
      expect(controller.isSelecting, isFalse);
      expect(await controller.select('c'), isTrue);
      controller.dispose();
    },
  );
  test('post-commit callback failure preserves persisted selection and releases lock', () async {
    String? persisted;
    final controller = WBEnvironmentController(
      environments: [
        for (final id in ['a', 'b'])
          WBEnvironment(
            id: id,
            label: id,
            baseUri: Uri.parse('https://$id.example.com'),
          ),
      ],
      initialEnvironmentId: 'a',
      persistSelection: (environment) async {
        persisted = environment.id;
      },
    );
    expect(
      await controller.select(
        'b',
        onSelected: (_) async => throw StateError('app setup'),
      ),
      isFalse,
    );
    expect(controller.selected.id, 'b');
    expect(persisted, 'b');
    expect(controller.error, isA<StateError>());
    expect(controller.isSelecting, isFalse);
    expect(await controller.select('a'), isTrue);
    controller.dispose();
  });

  test('invalid environment selection does not invoke persistence', () async {
    var writes = 0;
    final controller = WBEnvironmentController(
      environments: [
        WBEnvironment(
          id: 'a',
          label: 'A',
          baseUri: Uri.parse('https://a.example.com'),
        ),
      ],
      initialEnvironmentId: 'a',
      persistSelection: (_) async {
        writes++;
      },
    );
    await expectLater(controller.select('unknown'), throwsArgumentError);
    expect(writes, 0);
    expect(controller.isSelecting, isFalse);
    controller.dispose();
  });
}
