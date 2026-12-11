import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:widgets_box/src/components/inputs/wb_pin_field.dart';
import 'package:widgets_box/src/components/inputs/wb_date_field.dart';

void main() {
  Widget host(Widget child) => MaterialApp(home: Scaffold(body: child));
  testWidgets(
    'PIN observes replacement and programmatic controller edits at narrow width',
    (t) async {
      final first = TextEditingController(text: '12');
      final second = TextEditingController(text: '98');
      final focus1 = FocusNode();
      final focus2 = FocusNode();
      await t.pumpWidget(
        host(
          SizedBox(
            width: 250,
            child: WBPinField(length: 6, controller: first, focusNode: focus1),
          ),
        ),
      );
      await t.pumpWidget(
        host(
          SizedBox(
            width: 250,
            child: WBPinField(length: 6, controller: second, focusNode: focus2),
          ),
        ),
      );
      second.text = '345';
      await t.pump();
      expect(
        t.widget<TextField>(find.byType(TextField)).controller,
        same(second),
      );
      expect(find.text('3'), findsOneWidget);
      expect(t.takeException(), isNull);
      await t.pumpWidget(const SizedBox());
      first.text = 'alive';
      second.text = 'alive';
      first.dispose();
      second.dispose();
      focus1.dispose();
      focus2.dispose();
    },
  );
  testWidgets(
    'date picker clamps stale value to allowed range and updates controlled label',
    (t) async {
      DateTime? selected;
      await t.pumpWidget(
        host(
          WBDateField(
            value: DateTime(2020),
            firstDate: DateTime(2026),
            lastDate: DateTime(2027),
            onChanged: (value) => selected = value,
          ),
        ),
      );
      await t.tap(find.byType(WBDateField));
      await t.pumpAndSettle();
      expect(t.takeException(), isNull);
      await t.tap(find.text('OK'));
      await t.pumpAndSettle();
      expect(selected, DateTime(2026));
    },
  );
}
