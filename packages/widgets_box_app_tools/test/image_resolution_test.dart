import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:widgets_box_app_tools/src/media/wb_cached_image.dart';
import 'package:widgets_box_app_tools/src/media/file_image_stub.dart' as web;

void main() {
  testWidgets('invalid file URI degrades to the caller error widget', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: WBCachedImage(
          imageUrl: 'file:///tmp/image.svg?invalid=1',
          errorWidget: Text('invalid file'),
        ),
      ),
    );
    expect(tester.takeException(), isNull);
    expect(find.text('invalid file'), findsOneWidget);
  });
  testWidgets('web file adapter never attempts filesystem reads', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: web.fileImage(
          '/tmp/image.svg',
          svg: true,
          fit: BoxFit.cover,
          error: const Text('unsupported'),
        ),
      ),
    );
    expect(find.text('unsupported'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
