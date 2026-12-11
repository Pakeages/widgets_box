import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:widgets_box/src/states/wb_view_state.dart';
import 'package:widgets_box/src/states/wb_state_view.dart';

void main() {
  test('refresh error retains data separately from full failure', () {
    final state = WBViewState<String>.data(
      'previous',
      refresh: WBRefreshState.failed,
      refreshError: 'offline',
    );
    expect(state.data, 'previous');
    expect(state.kind, WBViewStateKind.data);
    expect(state.refreshError, 'offline');
  });
  testWidgets('skeleton cannot be tapped or focused', (tester) async {
    var tapped = false;
    await tester.pumpWidget(
      MaterialApp(
        home: WBStateView<String>(
          state: const WBViewState.loading(),
          skeletonWidget: TextButton(
            onPressed: () => tapped = true,
            child: const Text('skeleton'),
          ),
          builder: (context, value) => Text(value),
        ),
      ),
    );
    await tester.tap(find.text('skeleton'), warnIfMissed: false);
    expect(tapped, isFalse);
    expect(
      find.byWidgetPredicate((widget) => widget is Skeletonizer),
      findsOneWidget,
    );
    expect(find.byType(ExcludeSemantics), findsWidgets);
    expect(find.byType(ExcludeFocus), findsOneWidget);
  });
  testWidgets(
    'retry callback belongs to caller and data remains during refresh',
    (tester) async {
      var retried = 0;
      await tester.pumpWidget(
        MaterialApp(
          home: WBStateView<String>(
            state: const WBViewState.error('offline'),
            onRetry: () => retried++,
            builder: (context, value) => Text(value),
          ),
        ),
      );
      await tester.tap(find.text('Retry'));
      expect(retried, 1);
      await tester.pumpWidget(
        MaterialApp(
          home: WBStateView<String>(
            state: const WBViewState.data(
              'retained',
              refresh: WBRefreshState.refreshing,
            ),
            builder: (context, value) => Text(value),
          ),
        ),
      );
      expect(find.text('retained'), findsOneWidget);
      expect(find.byType(RefreshIndicator), findsNothing);
    },
  );
  testWidgets('refresh is opt-in and uses the child scrollable', (
    tester,
  ) async {
    var refreshes = 0;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: WBStateView<String>(
            state: const WBViewState.data('content'),
            onRefresh: () async {
              refreshes++;
            },
            refreshScrollOwnership: WBRefreshScrollOwnership.child,
            builder: (context, data) => ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              children: [Text(data)],
            ),
          ),
        ),
      ),
    );
    expect(find.byType(RefreshIndicator), findsOneWidget);
    await tester.drag(find.text('content'), const Offset(0, 500));
    await tester.pumpAndSettle();
    expect(refreshes, 1);
  });
  test('refresh requires an explicit child scroll contract', () {
    expect(
      () => WBStateView<String>(
        state: const WBViewState.data('content'),
        onRefresh: () async {},
        builder: (context, value) => Text(value),
      ),
      throwsAssertionError,
    );
  });
  testWidgets('refresh failure stays visible beside retained data', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: WBStateView<String>(
            state: const WBViewState.data(
              'retained',
              refresh: WBRefreshState.failed,
              refreshError: 'Could not refresh',
            ),
            builder: (context, value) => ListView(children: [Text(value)]),
          ),
        ),
      ),
    );
    expect(find.text('retained'), findsOneWidget);
    expect(find.text('Could not refresh'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
  testWidgets('refresh transitions retain child state', (tester) async {
    var initializations = 0;
    Widget surface(WBRefreshState refresh) => MaterialApp(
      home: WBStateView<String>(
        state: WBViewState.data('content', refresh: refresh),
        builder: (context, value) =>
            _RetainedContent(onInit: () => initializations++),
      ),
    );
    await tester.pumpWidget(surface(WBRefreshState.idle));
    await tester.pumpWidget(surface(WBRefreshState.refreshing));
    await tester.pumpWidget(surface(WBRefreshState.idle));
    expect(initializations, 1);
  });
  testWidgets('explicit loading builder takes priority over skeleton', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: WBStateView<String>(
          state: const WBViewState.loading(),
          loadingBuilder: (context) => const Text('Custom loading'),
          skeletonWidget: const Text('Safe sample content'),
          builder: (context, value) => Text(value),
        ),
      ),
    );
    expect(find.text('Custom loading'), findsOneWidget);
    expect(find.text('Safe sample content'), findsNothing);
    expect(
      find.byWidgetPredicate((widget) => widget is Skeletonizer),
      findsNothing,
    );
  });
}

class _RetainedContent extends StatefulWidget {
  const _RetainedContent({required this.onInit});
  final VoidCallback onInit;
  @override
  State<_RetainedContent> createState() => _RetainedContentState();
}

class _RetainedContentState extends State<_RetainedContent> {
  @override
  void initState() {
    super.initState();
    widget.onInit();
  }

  @override
  Widget build(BuildContext context) => const Text('retained state');
}
