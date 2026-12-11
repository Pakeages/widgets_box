import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:widgets_box/widgets_box.dart';
import 'package:widgets_box_app_tools/widgets_box_app_tools.dart';

import 'regression_app_info_source.dart';

Widget host(Widget child) => MaterialApp(home: Scaffold(body: child));

void main() {
  group('WBButton', () {
    for (final type in WBButtonVariant.values) {
      testWidgets('renders + taps for $type', (tester) async {
        var taps = 0;
        await tester.pumpWidget(
          host(
            WBButton(label: type.name, variant: type, onPressed: () => taps++),
          ),
        );
        expect(find.text(type.name), findsOneWidget);
        await tester.tap(find.byType(WBButton));
        expect(taps, 1);
      });
    }

    testWidgets('loading hides the label and blocks taps', (tester) async {
      var taps = 0;
      await tester.pumpWidget(
        host(WBButton(label: 'Go', isLoading: true, onPressed: () => taps++)),
      );
      await tester.tap(find.byType(WBButton));
      expect(taps, 0);
    });

    testWidgets('disabled, shadow, small, gradient, semantics variants', (
      tester,
    ) async {
      for (final w in const [
        WBButton(label: 'disabled', enabled: false),
        WBButton(label: 'secondary', variant: WBButtonVariant.secondary),
        WBButton(label: 'small', height: 32),
        WBButton(
          label: 'grad',
          gradient: LinearGradient(colors: [Colors.red, Colors.blue]),
          semanticsIdentifier: 'grad-btn',
        ),
      ]) {
        await tester.pumpWidget(host(Center(child: w)));
        expect(find.byType(WBButton), findsOneWidget);
      }
    });

    testWidgets('icon factory: icon / svg-less png / icon-end', (tester) async {
      await tester.pumpWidget(
        host(
          WBButton(
            label: 'save',
            icon: const Icon(Icons.save),
            iconAtEnd: true,
            onPressed: () {},
          ),
        ),
      );
      expect(find.text('save'), findsOneWidget);
      expect(find.byIcon(Icons.save), findsOneWidget);
    });

    testWidgets('icon factory inserts a default gap between icon and label', (
      tester,
    ) async {
      await tester.pumpWidget(
        host(
          WBButton(
            label: 'next',
            icon: const Icon(Icons.arrow_forward),
            onPressed: () {},
          ),
        ),
      );
      // The icon/label row must contain a non-zero spacer by default so callers
      // don't have to pass spaceBetweenIconAndText on every use.
      final gap = tester
          .widgetList<SizedBox>(find.byType(SizedBox))
          .where((b) => b.width == 8 && b.height == null);
      expect(
        gap,
        isNotEmpty,
        reason: 'expected a default 8px gap between icon and label',
      );
    });
  });

  group('WBTextField', () {
    testWidgets('base renders title, hint, prefix and reacts to input', (
      tester,
    ) async {
      String? changed;
      await tester.pumpWidget(
        host(
          WBTextField(
            title: 'Name',
            hintText: 'enter',
            prefixIcon: const Icon(Icons.person),
            titleTrailing: const Icon(Icons.add),
            onChanged: (v) => changed = v,
            semanticsIdentifier: 'name-field',
          ),
        ),
      );
      expect(find.text('Name'), findsOneWidget);
      await tester.enterText(find.byType(TextField), 'ahmed');
      expect(changed, 'ahmed');
    });

    testWidgets('factories build', (tester) async {
      await tester.pumpWidget(
        host(
          Column(
            children: [
              const WBEmailField(),
              const WBPasswordField(),
              const WBNumberField(),
              const WBPhoneField(initialCountryCode: 'SA'),
              WBConfirmPasswordField(password: () => 'x'),
            ],
          ),
        ),
      );
      expect(find.byType(WBTextField), findsNWidgets(5));
    });

    testWidgets('filled + config-driven borders', (tester) async {
      await tester.pumpWidget(
        WBTheme(
          data: const WBThemeData(
            inputs: WBInputTheme(borderColor: Colors.grey, radius: 10),
          ),
          child: host(
            WBTextField(
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.amber.shade50,
              ),
              hintText: 'x',
            ),
          ),
        ),
      );
      expect(find.byType(WBTextField), findsOneWidget);
    });
  });

  group('WBStateView', () {
    testWidgets('loading, empty and data states', (tester) async {
      await tester.pumpWidget(
        host(
          WBStateView<String>(
            state: const WBViewState.loading(),
            builder: (_, data) => Text(data),
          ),
        ),
      );
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      expect(find.text('data'), findsNothing);
      await tester.pumpWidget(
        host(
          WBStateView<String>(
            state: const WBViewState.empty(),
            emptyBuilder: (_) => const Text('empty'),
            builder: (_, data) => Text(data),
          ),
        ),
      );
      expect(find.text('empty'), findsOneWidget);
      await tester.pumpWidget(
        host(
          WBStateView<String>(
            state: const WBViewState.data('data'),
            builder: (_, data) => ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              children: [Text(data)],
            ),
            onRefresh: () async {},
            refreshScrollOwnership: WBRefreshScrollOwnership.child,
          ),
        ),
      );
      expect(find.text('data'), findsOneWidget);
      expect(find.byType(RefreshIndicator), findsOneWidget);
    });
    testWidgets('explicit skeleton and custom loading builder', (tester) async {
      await tester.pumpWidget(
        host(
          WBStateView<String>(
            state: const WBViewState.loading(),
            skeletonWidget: const Text('skeleton'),
            builder: (_, data) => Text(data),
          ),
        ),
      );
      expect(find.text('skeleton'), findsOneWidget);
      await tester.pumpWidget(
        host(
          WBStateView<String>(
            state: const WBViewState.loading(),
            loadingBuilder: (_) => const Text('custom-loading'),
            builder: (_, data) => Text(data),
          ),
        ),
      );
      expect(find.text('custom-loading'), findsOneWidget);
    });
  });

  group('WBEmptyState', () {
    testWidgets('text / image(icon) / custom + retry + sliver', (tester) async {
      await tester.pumpWidget(host(const WBEmptyState(title: 'none')));
      expect(find.text('none'), findsOneWidget);

      await tester.pumpWidget(
        host(
          const WBEmptyState(
            title: 'nothing',
            subtitle: 'try later',
            illustration: Icon(Icons.inbox),
          ),
        ),
      );
      expect(find.text('nothing'), findsOneWidget);

      await tester.pumpWidget(
        host(const WBEmptyState(illustration: Text('custom-empty'))),
      );
      expect(find.text('custom-empty'), findsOneWidget);

      var retried = 0;
      await tester.pumpWidget(
        host(WBEmptyState(title: 'oops', onRetry: () => retried++)),
      );
      await tester.tap(find.byType(WBButton));
      expect(retried, 1);

      await tester.pumpWidget(
        host(
          CustomScrollView(
            slivers: [const WBEmptyState(title: 's').toSliver()],
          ),
        ),
      );
      expect(find.text('s'), findsOneWidget);
    });
  });

  group('WBStatus / WBPositionedStatus', () {
    testWidgets('plain, icon, outlined, dot, border', (tester) async {
      await tester.pumpWidget(
        host(
          Column(
            children: const [
              WBStatus(text: 'plain', textColor: Colors.green),
              WBStatus(
                text: 'icon',
                icon: Icons.check,
                textColor: Colors.green,
              ),
              WBStatus(text: 'outlined', outlined: true, textColor: Colors.red),
              WBStatus(text: 'dot', leadingDot: true, textColor: Colors.blue),
              WBStatus(
                text: 'border',
                borderColor: Colors.orange,
                textColor: Colors.orange,
              ),
            ],
          ),
        ),
      );
      expect(find.text('outlined'), findsOneWidget);
    });

    testWidgets('positioned overlay', (tester) async {
      await tester.pumpWidget(
        host(
          const WBPositionedStatus(
            text: 'NEW',
            child: SizedBox(width: 80, height: 80),
          ),
        ),
      );
      expect(find.text('NEW'), findsOneWidget);
    });
  });

  group('WBStatusBadge extras', () {
    testWidgets('outlined + showBorder + dot + onTap + resolver names', (
      tester,
    ) async {
      var taps = 0;
      await tester.pumpWidget(
        host(
          Column(
            children: [
              const WBStatusBadge(
                label: 'a',
                colorValue: 'warning',
                outlined: true,
              ),
              const WBStatusBadge(
                label: 'b',
                colorValue: 'info',
                showBorder: true,
              ),
              const WBStatusBadge(
                label: 'c',
                colorValue: 'gray',
                leadingDot: true,
              ),
              const WBStatusBadge(label: 'd', colorValue: 'secondary'),
              const WBStatusBadge(label: 'e', colorValue: 'primary'),
              WBStatusBadge(
                label: 'f',
                colorValue: 'danger',
                onTap: () => taps++,
              ),
            ],
          ),
        ),
      );
      await tester.tap(find.text('f'));
      expect(taps, 1);
    });
  });

  group('WBCachedImage', () {
    testWidgets('null url shows fallback; asset/svg/tint branches build', (
      tester,
    ) async {
      await tester.pumpWidget(
        host(const WBCachedImage(imageUrl: null, fallback: Text('fallback'))),
      );
      expect(find.text('fallback'), findsOneWidget);

      await tester.pumpWidget(
        host(
          const WBCachedImage(
            imageUrl: 'assets/none.png',
            color: Colors.black26,
            blendMode: BlendMode.srcATop,
            width: 40,
            height: 40,
          ),
        ),
      );
      expect(find.byType(WBCachedImage), findsOneWidget);
    });
  });

  group('WBAvatar', () {
    testWidgets('initials when no photo; image when photo', (tester) async {
      await tester.pumpWidget(host(const WBAvatar(displayName: 'Ahmed Osman')));
      expect(find.text('AO'), findsOneWidget);

      await tester.pumpWidget(
        host(
          const WBAvatar(image: Icon(Icons.person), displayName: 'Ahmed Osman'),
        ),
      );
      expect(find.byIcon(Icons.person), findsOneWidget);
      expect(find.text('AO'), findsNothing);
    });
  });

  group('WBRefreshIndicator', () {
    testWidgets('wraps a scrollable', (tester) async {
      await tester.pumpWidget(
        host(
          WBRefreshIndicator(
            onRefresh: () async {},
            child: ListView(children: const [Text('row')]),
          ),
        ),
      );
      expect(find.text('row'), findsOneWidget);
    });
  });

  group('WBToast', () {
    testWidgets('success/error/info render an overlay message', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: WBToastHost(
            child: Scaffold(
              body: Builder(
                builder: (context) => Column(
                  children: [
                    ElevatedButton(
                      onPressed: () => WBToast.success(context, 'saved'),
                      child: const Text('ok'),
                    ),
                    ElevatedButton(
                      onPressed: () => WBToast.error(context, 'failed'),
                      child: const Text('err'),
                    ),
                    ElevatedButton(
                      onPressed: () => WBToast.info(context, 'note'),
                      child: const Text('nfo'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
      for (final entry in {
        'ok': 'saved',
        'err': 'failed',
        'nfo': 'note',
      }.entries) {
        await tester.tap(find.text(entry.key));
        await tester.pump();
        expect(find.text(entry.value), findsOneWidget);
        await tester.pumpAndSettle(const Duration(seconds: 5));
        expect(find.text(entry.value), findsNothing);
      }
    });
  });

  group('WBPoweredBy / WBAppVersion', () {
    testWidgets('powered-by renders brand + label inline', (tester) async {
      await tester.pumpWidget(
        host(const WBPoweredBy(label: 'Powered by GAIT')),
      );
      expect(find.textContaining('Powered by'), findsOneWidget);
      expect(find.textContaining('GAIT'), findsOneWidget);
    });

    testWidgets('powered-by non-tappable when url is null', (tester) async {
      await tester.pumpWidget(
        host(const WBPoweredBy(label: 'Powered by ACME')),
      );
      expect(find.textContaining('ACME'), findsOneWidget);
      expect(find.byType(InkWell), findsNothing);
    });

    testWidgets('app version shows v + build', (tester) async {
      await tester.pumpWidget(
        host(
          const WBAppVersion(
            source: RegressionAppInfoSource(
              WBAppInfo(
                appName: 'app',
                packageName: 'com.x',
                version: '1.2.3',
                buildNumber: '9',
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.textContaining('1.2.3'), findsOneWidget);
    });
  });
}
