import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:widgets_box_app_tools/widgets_box_app_tools.dart';

WBEnvironmentController controller() => WBEnvironmentController(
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
void main() {
  testWidgets('switcher remains disabled until app callback completes', (
    tester,
  ) async {
    final state = controller();
    final applying = Completer<void>();
    final applied = <String>[];
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: WBEnvironmentSwitcher(
            controller: state,
            label: 'Environment',
            onSelected: (environment) {
              applied.add(environment.id);
              return applying.future;
            },
          ),
        ),
      ),
    );
    await tester.tap(find.byType(DropdownButton<String>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('b').last);
    await tester.pumpAndSettle();
    expect(state.selected.id, 'b');
    expect(applied, ['b']);
    expect(
      tester
          .widget<DropdownButton<String>>(find.byType(DropdownButton<String>))
          .onChanged,
      isNull,
    );
    applying.complete();
    await tester.pumpAndSettle();
    expect(
      tester
          .widget<DropdownButton<String>>(find.byType(DropdownButton<String>))
          .onChanged,
      isNotNull,
    );
    await tester.pumpWidget(const SizedBox());
    state.dispose();
  });
  testWidgets(
    'failed app callback after disposal does not notify disposed UI',
    (tester) async {
      final state = controller();
      final applying = Completer<void>();
      var errors = 0;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: WBEnvironmentSwitcher(
              controller: state,
              label: 'Environment',
              onSelected: (_) => applying.future,
              onError: (_) {
                errors++;
              },
            ),
          ),
        ),
      );
      await tester.tap(find.byType(DropdownButton<String>));
      await tester.pumpAndSettle();
      await tester.tap(find.text('b').last);
      await tester.pumpAndSettle();
      await tester.pumpWidget(const SizedBox());
      applying.completeError(StateError('app setup'));
      await tester.pump();
      expect(errors, 0);
      expect(tester.takeException(), isNull);
      state.dispose();
    },
  );
}
