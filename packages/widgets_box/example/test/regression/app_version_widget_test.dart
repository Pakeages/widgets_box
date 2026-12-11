import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:widgets_box_app_tools/widgets_box_app_tools.dart';

import 'regression_app_info_source.dart';

void main() {
  testWidgets('version remains visible from the injected metadata source', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: WBAppVersion(
            source: RegressionAppInfoSource(
              WBAppInfo(
                appName: 'Support host',
                packageName: 'example.support.host',
                version: '2.4.0',
                buildNumber: '42',
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('2.4.0 (42)'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
