import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgets_box/widgets_box.dart';

void main() {
  testWidgets('viewport consumers rebuild only for their own metrics', (
    t,
  ) async {
    final widths = <double>[], heights = <double>[], insets = <double>[];
    final portraits = <bool>[], landscapes = <bool>[], tablets = <bool>[];

    Widget probe<T>(List<T> values, T Function(BuildContext) read) => Builder(
      builder: (context) {
        values.add(read(context));
        return const SizedBox.shrink();
      },
    );

    final child = Stack(
      textDirection: TextDirection.ltr,
      children: [
        probe(widths, (c) => c.width),
        probe(heights, (c) => c.height),
        probe(insets, (c) => c.keyboardInset),
        probe(portraits, (c) => c.isPortrait),
        probe(landscapes, (c) => c.isLandscape),
        probe(tablets, (c) => c.isTablet),
      ],
    );

    Future<void> pump(double width, double height, [double keyboard = 0]) =>
        t.pumpWidget(
          MediaQuery(
            data: MediaQueryData(
              size: Size(width, height),
              viewInsets: EdgeInsets.only(bottom: keyboard),
            ),
            child: child,
          ),
        );

    await pump(599, 800);
    await pump(599, 800, 300);
    await pump(599, 800);
    expect(insets, [0, 300, 0]);
    expect(tablets, [false]);
    await pump(600, 800);
    expect(tablets.last, isTrue);
    await pump(600, 500);
    expect(tablets.last, isFalse);
    expect(widths, [599, 600]);
    expect(heights, [800, 500]);
    expect(portraits, [true, false]);
    expect(landscapes, [false, true]);
    expect(insets, [0, 300, 0]);
  });
}
