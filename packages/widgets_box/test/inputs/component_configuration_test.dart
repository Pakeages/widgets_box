import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgets_box/src/foundation/theme/wb_theme.dart';
import 'package:widgets_box/src/foundation/theme/overlays_input_state_themes.dart';
import 'package:widgets_box/src/components/inputs/wb_dropdown_field.dart';
import 'package:widgets_box/src/components/inputs/wb_date_field.dart';
import 'package:widgets_box/src/components/inputs/wb_pin_field.dart';
import 'package:widgets_box/src/components/inputs/wb_field_label.dart';
import 'package:widgets_box/src/components/overlays/wb_sheet.dart';
import 'package:widgets_box/src/components/overlays/wb_dialog.dart';
import 'package:widgets_box/src/states/wb_state_view.dart';
import 'package:widgets_box/src/states/wb_view_state.dart';

void main() {
  testWidgets('partial label defaults merge and explicit instance wins', (
    t,
  ) async {
    await t.pumpWidget(
      MaterialApp(
        home: WBTheme(
          data: const WBThemeData(
            components: [
              WBFieldLabelTheme(
                style: TextStyle(fontSize: 21),
                requiredColor: Colors.red,
                padding: EdgeInsets.all(9),
              ),
            ],
          ),
          child: WBTheme(
            data: const WBThemeData(
              components: [WBFieldLabelTheme(requiredColor: Colors.green)],
            ),
            child: const Scaffold(
              body: Column(
                children: [
                  WBFieldLabel('inherited', isRequired: true),
                  WBFieldLabel('local', style: TextStyle(fontSize: 13)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
    expect(t.widget<Text>(find.text('inherited')).style!.fontSize, 21);
    expect(t.widget<Text>(find.text('local')).style!.fontSize, 13);
    expect(t.widget<Text>(find.text(' *')).style!.color, Colors.green);
  });
  testWidgets('dropdown retains required validation and disabled state', (
    t,
  ) async {
    final form = GlobalKey<FormState>();
    await t.pumpWidget(
      MaterialApp(
        home: WBTheme(
          data: const WBThemeData(
            components: [
              WBDropdownTheme(
                style: TextStyle(fontSize: 22),
                isExpanded: false,
                menuMaxHeight: 150,
              ),
            ],
          ),
          child: Scaffold(
            body: Form(
              key: form,
              child: WBDropdownField<int>(
                options: const [1, 2],
                isRequired: true,
                enabled: false,
                onChanged: (_) {},
              ),
            ),
          ),
        ),
      ),
    );
    expect(
      t.widget<DropdownButton<int>>(find.byType(DropdownButton<int>)).onChanged,
      isNull,
    );
    expect(form.currentState!.validate(), false);
    await t.pump();
    expect(find.text('This field is required'), findsOneWidget);
  });
  testWidgets(
    'date formatting and style inherit while disabled picker stays closed',
    (t) async {
      await t.pumpWidget(
        MaterialApp(
          home: WBTheme(
            data: const WBThemeData(
              components: [
                WBDateTheme(pattern: 'yyyy', style: TextStyle(fontSize: 20)),
              ],
            ),
            child: Scaffold(
              body: WBDateField(
                value: DateTime(2026, 12, 11),
                enabled: false,
                onChanged: (_) {},
                configuration: const WBDateTheme(pattern: 'MM'),
              ),
            ),
          ),
        ),
      );
      expect(t.widget<Text>(find.text('12')).style!.fontSize, 20);
      await t.tap(find.text('12'));
      await t.pumpAndSettle();
      expect(find.byType(DatePickerDialog), findsNothing);
    },
  );
  testWidgets('PIN theme overrides cells without changing native privacy', (
    t,
  ) async {
    final controller = TextEditingController(text: '12');
    await t.pumpWidget(
      MaterialApp(
        home: WBTheme(
          data: const WBThemeData(
            components: [
              WBPinTheme(
                cellSize: 60,
                spacing: 0,
                radius: 16,
                fillColor: Colors.red,
              ),
            ],
          ),
          child: Scaffold(
            body: WBPinField(
              controller: controller,
              obscure: true,
              cellSize: 50,
              configuration: const WBPinTheme(fillColor: Colors.green),
            ),
          ),
        ),
      ),
    );
    final cells = t
        .widgetList<Container>(find.byType(Container))
        .where((c) => c.decoration is BoxDecoration)
        .toList();
    expect(cells.first.constraints!.maxWidth, 50);
    expect((cells.first.decoration! as BoxDecoration).color, Colors.green);
    expect(t.widget<TextField>(find.byType(TextField)).obscureText, true);
    expect(find.text('•'), findsNWidgets(2));
    await t.pumpWidget(const SizedBox());
    controller.text = 'still owned';
    controller.dispose();
  });
  testWidgets(
    'sheet captures scope below root Navigator and local style wins',
    (t) async {
      late BuildContext target;
      await t.pumpWidget(
        MaterialApp(
          home: WBTheme(
            data: const WBThemeData(
              components: [
                WBSheetTheme(
                  titleStyle: TextStyle(fontSize: 25),
                  showHandle: false,
                ),
                WBFieldLabelTheme(style: TextStyle(fontSize: 18)),
              ],
            ),
            child: Builder(
              builder: (c) {
                target = c;
                return const Scaffold();
              },
            ),
          ),
        ),
      );
      WBSheets.show<void>(
        target,
        title: 'sheet',
        configuration: const WBSheetTheme(titleStyle: TextStyle(fontSize: 17)),
        builder: (_) => const WBFieldLabel('captured'),
      );
      await t.pumpAndSettle();
      expect(t.widget<Text>(find.text('sheet')).style!.fontSize, 17);
      expect(t.widget<Text>(find.text('captured')).style!.fontSize, 18);
    },
  );
  testWidgets('explicit sheet radius overrides inherited shape', (t) async {
    late BuildContext target;
    await t.pumpWidget(
      MaterialApp(
        home: WBTheme(
          data: const WBThemeData(
            components: [
              WBSheetTheme(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(Radius.circular(30)),
                ),
              ),
            ],
          ),
          child: Builder(
            builder: (c) {
              target = c;
              return const Scaffold();
            },
          ),
        ),
      ),
    );
    WBSheets.show<void>(
      target,
      radius: 10,
      builder: (_) => const Text('shape'),
    );
    await t.pumpAndSettle();
    final shape =
        t.widget<BottomSheet>(find.byType(BottomSheet)).shape!
            as RoundedRectangleBorder;
    expect(
      shape.borderRadius.resolve(TextDirection.ltr).topLeft,
      const Radius.circular(10),
    );
  });
  testWidgets(
    'dialog wrapper retains inherited configuration outside navigator',
    (t) async {
      late BuildContext target;
      await t.pumpWidget(
        MaterialApp(
          home: WBTheme(
            data: WBThemeData(
              components: [
                const WBFieldLabelTheme(style: TextStyle(fontSize: 18)),
                WBDialogTheme(
                  titleStyle: const TextStyle(fontSize: 23),
                  dialogBuilder: (c, child) => Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [const WBFieldLabel('dialog scope'), child!],
                  ),
                ),
              ],
            ),
            child: Builder(
              builder: (c) {
                target = c;
                return const Scaffold();
              },
            ),
          ),
        ),
      );
      WBDialogs.alert(target, title: 'dialog');
      await t.pumpAndSettle();
      expect(t.widget<Text>(find.text('dialog')).style!.fontSize, 23);
      expect(t.widget<Text>(find.text('dialog scope')).style!.fontSize, 18);
    },
  );
  testWidgets('state loading builder resolves instance then theme', (t) async {
    await t.pumpWidget(
      MaterialApp(
        home: WBTheme(
          data: WBThemeData(
            components: [
              WBStateViewTheme(loadingBuilder: (_) => const Text('global')),
            ],
          ),
          child: WBStateView<int>(
            state: const WBViewState.loading(),
            loadingBuilder: (_) => const Text('local'),
            builder: (_, v) => Text('$v'),
          ),
        ),
      ),
    );
    expect(find.text('local'), findsOneWidget);
    expect(find.text('global'), findsNothing);
  });
}
