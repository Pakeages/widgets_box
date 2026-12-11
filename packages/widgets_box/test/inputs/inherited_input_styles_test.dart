import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:widgets_box/widgets_box.dart';

void main() {
  testWidgets(
    'partial native decoration inherits family style and local values win',
    (t) async {
      await t.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: WBTheme(
              data: const WBThemeData(
                inputs: WBInputTheme(
                  fillColor: Colors.red,
                  filled: true,
                  borderWidth: 3,
                  decoration: InputDecoration(
                    hintStyle: TextStyle(fontSize: 18),
                    contentPadding: EdgeInsets.all(19),
                  ),
                  style: TextStyle(fontSize: 21),
                  cursorColor: Colors.green,
                ),
              ),
              child: const WBTextField(
                decoration: InputDecoration(filled: false, hintText: 'Local'),
                options: WBInputOptions(style: TextStyle(color: Colors.blue)),
              ),
            ),
          ),
        ),
      );
      final field = t.widget<TextField>(find.byType(TextField));
      expect(field.decoration!.filled, isFalse);
      expect(field.decoration!.contentPadding, const EdgeInsets.all(19));
      expect(field.decoration!.hintStyle!.fontSize, 18);
      expect(field.decoration!.hintText, 'Local');
      expect(field.style!.fontSize, 21);
      expect(field.style!.color, Colors.blue);
      expect(field.cursorColor, Colors.green);
    },
  );
}
