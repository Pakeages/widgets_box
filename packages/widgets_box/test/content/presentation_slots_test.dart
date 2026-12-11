import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgets_box/widgets_box.dart';

void main() {
  testWidgets('nested image defaults retain fallback and local fallback wins', (
    t,
  ) async {
    Widget page(Widget? local) => MaterialApp(
      home: Scaffold(
        body: WBTheme(
          data: const WBThemeData(
            components: [
              WBImageTheme(fallback: Text('global fallback'), width: 100),
            ],
          ),
          child: WBTheme(
            data: const WBThemeData(components: [WBImageTheme(radius: 3)]),
            child: WBImage(fallback: local),
          ),
        ),
      ),
    );
    await t.pumpWidget(page(null));
    expect(find.text('global fallback'), findsOneWidget);
    expect(t.getSize(find.byType(WBImage)).width, 100);
    await t.pumpWidget(page(const Text('local fallback')));
    expect(find.text('local fallback'), findsOneWidget);
    expect(find.text('global fallback'), findsNothing);
    await t.pumpWidget(page(const SizedBox.shrink()));
    expect(find.textContaining('fallback'), findsNothing);
  });

  for (final local in [false, true]) {
    testWidgets(
      'image loading and failure use ${local ? 'local' : 'theme'} slots',
      (t) async {
        final image = _ControlledImage();
        await t.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: WBTheme(
                data: const WBThemeData(
                  components: [
                    WBImageTheme(
                      placeholder: Text('theme loading'),
                      fallback: Text('theme failed'),
                    ),
                  ],
                ),
                child: WBImage(
                  image: image,
                  placeholder: local ? const Text('local loading') : null,
                  fallback: local ? const Text('local failed') : null,
                ),
              ),
            ),
          ),
        );
        expect(
          find.text(local ? 'local loading' : 'theme loading'),
          findsOneWidget,
        );
        image.result.completeError(
          StateError('image unavailable'),
          StackTrace.current,
        );
        await t.pump();
        expect(
          find.text(local ? 'local failed' : 'theme failed'),
          findsOneWidget,
        );
        expect(find.textContaining('loading'), findsNothing);
        expect(t.takeException(), isNull);
        await t.pumpWidget(const SizedBox.shrink());
        await image.evict();
      },
    );
  }

  testWidgets(
    'empty illustration inherits independently and an empty local widget overrides',
    (t) async {
      Widget page(Widget? illustration) => MaterialApp(
        home: Scaffold(
          body: WBTheme(
            data: const WBThemeData(
              components: [
                WBEmptyStateTheme(
                  illustration: Icon(Icons.inbox),
                  titleStyle: TextStyle(fontSize: 21),
                ),
              ],
            ),
            child: WBTheme(
              data: const WBThemeData(
                components: [WBEmptyStateTheme(spacing: 15)],
              ),
              child: WBEmptyState(title: 'Nothing', illustration: illustration),
            ),
          ),
        ),
      );
      await t.pumpWidget(page(null));
      expect(find.byIcon(Icons.inbox), findsOneWidget);
      expect(t.widget<Text>(find.text('Nothing')).style!.fontSize, 21);
      await t.pumpWidget(page(const Icon(Icons.search)));
      expect(find.byIcon(Icons.search), findsOneWidget);
      expect(find.byIcon(Icons.inbox), findsNothing);
      await t.pumpWidget(page(const SizedBox.shrink()));
      expect(find.byType(Icon), findsNothing);
    },
  );

  test('slot changes participate in equality copyWith and partial merging', () {
    const fallback = Text('fallback');
    const placeholder = Text('placeholder');
    const illustration = Icon(Icons.inbox);
    const image = WBImageTheme(fallback: fallback);
    final mergedImage = image.merge(
      const WBImageTheme(placeholder: placeholder),
    );
    expect(mergedImage.fallback, same(fallback));
    expect(mergedImage.placeholder, same(placeholder));
    expect(image, isNot(mergedImage));
    expect(image.copyWith(placeholder: placeholder), mergedImage);
    const empty = WBEmptyStateTheme(illustration: illustration);
    expect(
      empty.merge(const WBEmptyStateTheme(spacing: 2)).illustration,
      same(illustration),
    );
    expect(empty.copyWith(illustration: const SizedBox.shrink()), isNot(empty));
  });
}

class _ControlledImage extends ImageProvider<_ControlledImage> {
  final result = Completer<ImageInfo>();
  @override
  Future<_ControlledImage> obtainKey(ImageConfiguration configuration) =>
      SynchronousFuture(this);
  @override
  ImageStreamCompleter loadImage(
    _ControlledImage key,
    ImageDecoderCallback decode,
  ) => OneFrameImageStreamCompleter(result.future);
}
