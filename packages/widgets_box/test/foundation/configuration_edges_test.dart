import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:widgets_box/widgets_box.dart';

Widget host(Widget child, WBThemeData data) => MaterialApp(
  home: Scaffold(
    body: WBTheme(data: data, child: child),
  ),
);
void main() {
  testWidgets(
    'local compound button settings outrank inherited variant styles',
    (t) async {
      await t.pumpWidget(
        host(
          WBButton(
            label: 'action',
            onPressed: () {},
            config: const WBButtonTheme(
              foregroundColor: Colors.blue,
              height: 58,
            ),
          ),
          const WBThemeData(
            buttons: WBButtonTheme(
              primaryStyle: ButtonStyle(
                foregroundColor: WidgetStatePropertyAll(Colors.red),
                minimumSize: WidgetStatePropertyAll(Size(0, 70)),
              ),
            ),
          ),
        ),
      );
      final style = t
          .widget<ElevatedButton>(find.byType(ElevatedButton))
          .style!;
      expect(style.foregroundColor!.resolve({}), Colors.blue);
      expect(style.minimumSize!.resolve({})!.height, 58);
    },
  );
  testWidgets('native hint sizing flags survive synthetic field composition', (
    t,
  ) async {
    await t.pumpWidget(
      host(
        const WBTextField(hintText: 'Hint'),
        const WBThemeData(
          inputs: WBInputTheme(
            decoration: InputDecoration(
              maintainHintSize: false,
              maintainLabelSize: true,
            ),
          ),
        ),
      ),
    );
    final decoration = t.widget<TextField>(find.byType(TextField)).decoration!;
    expect(decoration.maintainHintSize, isFalse);
    expect(decoration.maintainLabelSize, isTrue);
  });
  testWidgets(
    'explicit dropdown radius outranks inherited native border geometry',
    (t) async {
      const theme = WBThemeData(
        inputs: WBInputTheme(
          decoration: InputDecoration(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(30)),
            ),
          ),
        ),
      );
      await t.pumpWidget(
        host(
          WBDropdownField<String>(
            options: const ['one'],
            radius: 5,
            onChanged: (_) {},
          ),
          theme,
        ),
      );
      final decorator = t.widget<InputDecorator>(find.byType(InputDecorator));
      expect(
        (decorator.decoration.border! as OutlineInputBorder).borderRadius,
        BorderRadius.circular(5),
      );
    },
  );
  testWidgets(
    'toast uses invocation scope and per-call colors above its host',
    (t) async {
      await t.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: WBToastHost(
              child: WBTheme(
                data: const WBThemeData(
                  toasts: WBToastTheme(
                    infoColor: Colors.red,
                    radius: 19,
                    padding: EdgeInsets.all(25),
                  ),
                ),
                child: Builder(
                  builder: (context) => WBButton(
                    label: 'toast',
                    onPressed: () => WBToast.show(
                      context,
                      'Message',
                      config: const WBToastTheme(infoColor: Colors.blue),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      );
      await t.tap(find.text('toast'));
      await t.pump();
      final material = t
          .widgetList<Material>(find.byType(Material))
          .where((m) => m.color == Colors.blue)
          .single;
      expect(material.borderRadius, BorderRadius.circular(19));
      expect(find.text('Message'), findsOneWidget);
      await t.pumpWidget(const SizedBox());
    },
  );
  testWidgets('cursor appearance inherits and explicit options win', (t) async {
    await t.pumpWidget(
      host(
        const WBTextField(options: WBInputOptions(cursorWidth: 4)),
        const WBThemeData(
          inputs: WBInputTheme(
            cursorWidth: 3,
            cursorRadius: Radius.circular(6),
            cursorColor: Colors.green,
            showCursor: false,
          ),
        ),
      ),
    );
    final field = t.widget<TextField>(find.byType(TextField));
    expect(field.cursorWidth, 4);
    expect(field.cursorRadius, const Radius.circular(6));
    expect(field.cursorColor, Colors.green);
    expect(field.showCursor, isFalse);
  });
}
