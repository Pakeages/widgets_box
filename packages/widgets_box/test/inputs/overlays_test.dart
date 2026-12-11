import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:widgets_box/src/components/overlays/toast/wb_toast.dart';
import 'package:widgets_box/src/foundation/theme/wb_theme.dart';

void main() {
  testWidgets(
    'toast replacement cancels earlier expiry and teardown cancels timer',
    (t) async {
      late BuildContext target;
      await t.pumpWidget(
        MaterialApp(
          home: WBToastHost(
            child: Builder(
              builder: (context) {
                target = context;
                return const Scaffold();
              },
            ),
          ),
        ),
      );
      WBToast.success(target, 'first', duration: const Duration(seconds: 1));
      await t.pump();
      expect(find.text('first'), findsOneWidget);
      await t.pump(const Duration(milliseconds: 500));
      WBToast.error(target, 'second', duration: const Duration(seconds: 2));
      await t.pump();
      await t.pump(const Duration(milliseconds: 600));
      expect(find.text('first'), findsNothing);
      expect(find.text('second'), findsOneWidget);
      await t.pumpWidget(const SizedBox());
      await t.pump(const Duration(seconds: 3));
      expect(t.takeException(), isNull);
    },
  );
  testWidgets('toast respects scoped message style', (t) async {
    late BuildContext target;
    await t.pumpWidget(
      MaterialApp(
        home: WBTheme(
          data: const WBThemeData(
            toasts: WBToastTheme(textStyle: TextStyle(fontSize: 19)),
          ),
          child: WBToastHost(
            child: Builder(
              builder: (context) {
                target = context;
                return const Scaffold();
              },
            ),
          ),
        ),
      ),
    );
    WBToast.info(target, 'styled');
    await t.pump();
    expect(t.widget<Text>(find.text('styled')).style!.fontSize, 19);
    await t.pumpWidget(const SizedBox());
  });
}
