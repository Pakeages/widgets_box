import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:widgets_box_shorebird/widgets_box_shorebird.dart';

class PatchSource implements WBShorebirdPatchSource {
  PatchSource(this.result);
  final Future<int?> result;
  @override
  Future<int?> readCurrentPatch() => result;
}

void main() {
  testWidgets('base runtime without patch displays fallback', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: WBPatchCaption(
          source: PatchSource(Future.value(null)),
          fallback: const Text('base'),
        ),
      ),
    );
    await tester.pump();
    expect(find.text('base'), findsOneWidget);
  });
  testWidgets('patch completion after disposal is harmless', (tester) async {
    final pending = Completer<int?>();
    await tester.pumpWidget(
      MaterialApp(home: WBPatchCaption(source: PatchSource(pending.future))),
    );
    await tester.pumpWidget(const SizedBox());
    pending.completeError(StateError('late runtime error'));
    await tester.pump();
    expect(tester.takeException(), isNull);
  });

  testWidgets('patch is shown and replacement cannot show stale result', (
    tester,
  ) async {
    final old = Completer<int?>();
    await tester.pumpWidget(
      MaterialApp(home: WBPatchCaption(source: PatchSource(old.future))),
    );
    await tester.pumpWidget(
      MaterialApp(home: WBPatchCaption(source: PatchSource(Future.value(4)))),
    );
    await tester.pump();
    expect(find.text('4'), findsOneWidget);
    old.complete(2);
    await tester.pump();
    expect(find.text('2'), findsNothing);
  });
  testWidgets('unavailable and failing runtimes show fallback', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: WBPatchCaption(
          source: ThrowingPatchSource(),
          fallback: const Text('none'),
        ),
      ),
    );
    await tester.pump();
    expect(find.text('none'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
    expect(tester.takeException(), isNull);
  });
}

class ThrowingPatchSource implements WBShorebirdPatchSource {
  @override
  Future<int?> readCurrentPatch() async => throw StateError('unavailable');
}
