import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgets_box/widgets_box.dart';
import 'package:widgets_box_shorebird/widgets_box_shorebird.dart';

class CountingPatch implements WBShorebirdPatchSource {
  CountingPatch(this.number);
  final int? number;
  int reads = 0;
  @override
  Future<int?> readCurrentPatch() async {
    reads++;
    return number;
  }
}

void main() {
  testWidgets(
    'patch partial scope and local text style preserve cached source',
    (tester) async {
      final source = CountingPatch(3);
      Widget host(Color color, {TextStyle? local}) => MaterialApp(
        home: WBTheme(
          data: WBThemeData(
            components: [
              WBPatchCaptionTheme(
                style: TextStyle(color: color),
                textAlign: TextAlign.end,
              ),
            ],
          ),
          child: WBTheme(
            data: const WBThemeData(
              components: [
                WBPatchCaptionTheme(
                  maxLines: 1,
                  style: TextStyle(fontSize: 18),
                ),
              ],
            ),
            child: WBPatchCaption(source: source, style: local),
          ),
        ),
      );
      await tester.pumpWidget(host(Colors.red));
      await tester.pump();
      expect(tester.widget<Text>(find.text('3')).style?.color, Colors.red);
      expect(tester.widget<Text>(find.text('3')).maxLines, 1);
      expect(tester.widget<Text>(find.text('3')).style?.fontSize, 18);
      await tester.pumpWidget(
        host(Colors.blue, local: const TextStyle(color: Colors.green)),
      );
      await tester.pump();
      expect(tester.widget<Text>(find.text('3')).style?.color, Colors.green);
      expect(tester.widget<Text>(find.text('3')).textAlign, TextAlign.end);
      expect(source.reads, 1);
    },
  );
  testWidgets('base runtime uses configured fallback with local precedence', (
    tester,
  ) async {
    final source = CountingPatch(null);
    Widget host(Widget? local) => MaterialApp(
      home: WBTheme(
        data: const WBThemeData(
          components: [WBPatchCaptionTheme(fallback: Text('configured'))],
        ),
        child: WBPatchCaption(source: source, fallback: local),
      ),
    );
    await tester.pumpWidget(host(null));
    await tester.pump();
    expect(find.text('configured'), findsOneWidget);
    await tester.pumpWidget(host(const Text('local')));
    await tester.pump();
    expect(find.text('local'), findsOneWidget);
    expect(source.reads, 1);
  });
}
