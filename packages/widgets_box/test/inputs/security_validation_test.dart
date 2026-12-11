import 'package:material_ui/material_ui.dart';
import 'package:flutter/semantics.dart' show SemanticsNode;
import 'package:flutter_test/flutter_test.dart';
import 'package:widgets_box/src/components/buttons/wb_button.dart';
import 'package:widgets_box/src/components/inputs/wb_pin_field.dart';
import 'package:widgets_box/src/components/inputs/wb_dropdown_field.dart';

void main() {
  testWidgets(
    'obscured PIN hides the native editable value as well as its cells',
    (t) async {
      await t.pumpWidget(
        const MaterialApp(home: Scaffold(body: WBPinField(obscure: true))),
      );
      await t.enterText(find.byType(TextField), '1234');
      expect(t.widget<TextField>(find.byType(TextField)).obscureText, isTrue);
      expect(find.text('1'), findsNothing);
    },
  );
  testWidgets(
    'required dropdown is enforced before custom validation with a visible message',
    (t) async {
      final key = GlobalKey<FormState>();
      await t.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Form(
              key: key,
              child: WBDropdownField<String>(
                options: const ['one'],
                isRequired: true,
                onChanged: (_) {},
                validator: (_) => null,
              ),
            ),
          ),
        ),
      );
      expect(key.currentState!.validate(), isFalse);
      await t.pump();
      expect(find.text('This field is required'), findsOneWidget);
    },
  );
  testWidgets('busy primary button keeps an indicator with visible contrast', (
    t,
  ) async {
    await t.pumpWidget(
      const MaterialApp(
        home: Scaffold(body: WBButton(label: 'Save', isLoading: true)),
      ),
    );
    final button = t.widget<ElevatedButton>(find.byType(ElevatedButton));
    final indicator = t.widget<CircularProgressIndicator>(
      find.byType(CircularProgressIndicator),
    );
    final context = t.element(find.byType(WBButton));
    final raw = button.style!.backgroundColor!.resolve({WidgetState.disabled})!;
    final background = Color.alphaBlend(
      raw,
      Theme.of(context).colorScheme.surface,
    );
    final foreground = indicator.color!;
    final a = background.computeLuminance(), b = foreground.computeLuminance();
    final contrast = ((a > b ? a : b) + .05) / ((a < b ? a : b) + .05);
    expect(contrast, greaterThanOrEqualTo(3));
    await t.pumpWidget(const SizedBox());
  });
  testWidgets('a labelled action exposes one accessible button', (t) async {
    final handle = t.ensureSemantics();
    try {
      await t.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: WBButton(label: 'Save', onPressed: () {}),
          ),
        ),
      );
      final buttons = <String>[];
      void visit(SemanticsNode node) {
        final data = node.getSemanticsData();
        if (data.flagsCollection.isButton) buttons.add(data.label);
        node.visitChildren((child) {
          visit(child);
          return true;
        });
      }

      visit(
        t.binding.renderViews.single.owner!.semanticsOwner!.rootSemanticsNode!,
      );
      expect(buttons, ['Save']);
      buttons.clear();
      await t.pumpWidget(
        const MaterialApp(
          home: Scaffold(body: WBButton(label: 'Save', isLoading: true)),
        ),
      );
      visit(
        t.binding.renderViews.single.owner!.semanticsOwner!.rootSemanticsNode!,
      );
      expect(buttons, ['Save']);
      await t.pumpWidget(const SizedBox());
    } finally {
      handle.dispose();
    }
  });
  testWidgets('busy gradient button keeps a contrasting fallback surface', (
    t,
  ) async {
    await t.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: WBButton(
            label: 'Save',
            isLoading: true,
            gradient: LinearGradient(colors: [Colors.blue, Colors.indigo]),
          ),
        ),
      ),
    );
    final button = t.widget<ElevatedButton>(find.byType(ElevatedButton));
    final indicator = t.widget<CircularProgressIndicator>(
      find.byType(CircularProgressIndicator),
    );
    final context = t.element(find.byType(WBButton));
    final raw = button.style!.backgroundColor!.resolve({WidgetState.disabled})!;
    final background = Color.alphaBlend(
      raw,
      Theme.of(context).colorScheme.surface,
    );
    final a = background.computeLuminance(),
        b = indicator.color!.computeLuminance();
    expect(
      ((a > b ? a : b) + .05) / ((a < b ? a : b) + .05),
      greaterThanOrEqualTo(3),
    );
    await t.pumpWidget(const SizedBox());
  });
}
