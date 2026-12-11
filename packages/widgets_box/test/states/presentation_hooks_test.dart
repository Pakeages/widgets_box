import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgets_box/src/foundation/theme/wb_theme.dart';
import 'package:widgets_box/src/foundation/theme/wb_state_view_theme.dart';
import 'package:widgets_box/src/states/wb_state_view.dart';
import 'package:widgets_box/src/states/wb_view_state.dart';

void main() {
  testWidgets(
    'theme error presentation receives owner retry and message, local wins',
    (t) async {
      var retries = 0;
      void retry() => retries++;
      Widget host({bool local = false}) => MaterialApp(
        home: WBTheme(
          data: WBThemeData(
            components: [
              WBStateViewTheme(
                errorBuilder: (_, message, onRetry) => TextButton(
                  onPressed: onRetry,
                  child: Text('global $message'),
                ),
              ),
            ],
          ),
          child: WBTheme(
            data: const WBThemeData(
              components: [WBStateViewTheme(progressColor: Colors.red)],
            ),
            child: WBStateView<int>(
              state: const WBViewState.error('offline'),
              onRetry: retry,
              errorBuilder: local
                  ? (_, message, onRetry) => TextButton(
                      onPressed: onRetry,
                      child: Text('local $message'),
                    )
                  : null,
              builder: (_, value) => Text('$value'),
            ),
          ),
        ),
      );
      await t.pumpWidget(host());
      expect(find.text('global offline'), findsOneWidget);
      await t.tap(find.text('global offline'));
      expect(retries, 1);
      await t.pumpWidget(host(local: true));
      expect(find.text('local offline'), findsOneWidget);
      expect(find.text('global offline'), findsNothing);
      await t.tap(find.text('local offline'));
      expect(retries, 2);
    },
  );
  testWidgets(
    'theme refresh status receives current state and retains data, local wins',
    (t) async {
      Widget host({bool local = false, bool idle = false}) => MaterialApp(
        home: WBTheme(
          data: WBThemeData(
            components: [
              WBStateViewTheme(
                refreshStatusBuilder: (_, status, error) =>
                    Text('global ${status.name} $error'),
              ),
            ],
          ),
          child: WBStateView<int>(
            state: idle
                ? const WBViewState.data(42)
                : const WBViewState.data(
                    42,
                    refresh: WBRefreshState.failed,
                    refreshError: 'offline',
                  ),
            refreshStatusBuilder: local
                ? (_, status, error) => Text('local ${status.name} $error')
                : null,
            builder: (_, value) => Text('data $value'),
          ),
        ),
      );
      await t.pumpWidget(host());
      expect(find.text('global failed offline'), findsOneWidget);
      expect(find.text('data 42'), findsOneWidget);
      await t.pumpWidget(host(local: true));
      expect(find.text('local failed offline'), findsOneWidget);
      expect(find.text('global failed offline'), findsNothing);
      expect(find.text('data 42'), findsOneWidget);
      await t.pumpWidget(host(idle: true));
      expect(find.text('global idle null'), findsNothing);
      expect(find.text('data 42'), findsOneWidget);
    },
  );
}
