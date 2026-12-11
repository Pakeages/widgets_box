import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:widgets_box/widgets_box.dart';

void main() {
  testWidgets(
    'skeleton effect follows the active theme without a legacy Theme ancestor',
    (t) async {
      Widget host(Brightness brightness) => MaterialApp(
        theme: ThemeData(brightness: brightness),
        home: Scaffold(
          body: WBStateView<String>(
            state: const WBViewState.loading(),
            skeletonWidget: const Text('Loading safe content'),
            builder: (_, value) => Text(value),
          ),
        ),
      );
      await t.pumpWidget(host(Brightness.light));
      final light = t
          .widget<Skeletonizer>(
            find.byWidgetPredicate((widget) => widget is Skeletonizer),
          )
          .effect;
      expect(light, isA<ShimmerEffect>());
      await t.pumpWidget(host(Brightness.dark));
      await t.pump(const Duration(milliseconds: 300));
      final dark =
          t
                  .widget<Skeletonizer>(
                    find.byWidgetPredicate((widget) => widget is Skeletonizer),
                  )
                  .effect
              as ShimmerEffect;
      expect(dark.colors, isNot((light as ShimmerEffect).colors));
      expect(
        dark.colors.first.computeLuminance(),
        lessThan(light.colors.first.computeLuminance()),
      );
      await t.pumpWidget(const SizedBox());
    },
  );
  testWidgets('reduced motion uses a static skeleton effect', (t) async {
    await t.pumpWidget(
      MaterialApp(
        home: MediaQuery(
          data: const MediaQueryData(disableAnimations: true),
          child: Scaffold(
            body: WBStateView<String>(
              state: const WBViewState.loading(),
              skeletonWidget: const Text('Loading safe content'),
              builder: (_, value) => Text(value),
            ),
          ),
        ),
      ),
    );
    final effect = t
        .widget<Skeletonizer>(
          find.byWidgetPredicate((widget) => widget is Skeletonizer),
        )
        .effect;
    expect(effect, isA<SolidColorEffect>());
    expect(effect!.duration, Duration.zero);
    await t.pumpWidget(const SizedBox());
  });
}
