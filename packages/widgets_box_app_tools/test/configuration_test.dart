import 'dart:async';

import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgets_box/widgets_box.dart';
import 'package:widgets_box_app_tools/widgets_box_app_tools.dart';

Widget host(
  Widget child, {
  List<WBComponentConfiguration> components = const [],
}) => MaterialApp(
  locale: const Locale('en'),
  supportedLocales: WBLocalizations.supportedLocales,
  localizationsDelegates: WBLocalizations.delegates,
  home: Scaffold(
    body: WBTheme(
      data: WBThemeData(components: components),
      child: child,
    ),
  ),
);

class CountingInfo implements WBAppInfoSource {
  int reads = 0;
  @override
  Future<WBAppInfo> read() async {
    reads++;
    return const WBAppInfo(
      appName: 'Host',
      packageName: 'host',
      version: '2.1',
      buildNumber: '7',
    );
  }
}

class PendingInfo implements WBAppInfoSource {
  PendingInfo(this.result);
  final Future<WBAppInfo> result;
  @override
  Future<WBAppInfo> read() => result;
}

void main() {
  testWidgets(
    'metadata configured loading updates and error fallback are consumed',
    (tester) async {
      final pending = Completer<WBAppInfo>();
      final source = PendingInfo(pending.future);
      Widget frame(String label) => host(
        WBAppVersion(source: source),
        components: [
          WBAppVersionTheme(
            loading: Text(label),
            errorFallback: const Text('unavailable'),
          ),
        ],
      );
      await tester.pumpWidget(frame('loading first'));
      expect(find.text('loading first'), findsOneWidget);
      await tester.pumpWidget(frame('loading changed'));
      expect(find.text('loading changed'), findsOneWidget);
      pending.completeError(StateError('metadata unavailable'));
      await tester.pumpAndSettle();
      expect(find.text('unavailable'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('image scopes inherit fields while local zero wins', (
    tester,
  ) async {
    await tester.pumpWidget(
      host(
        const WBTheme(
          data: WBThemeData(components: [WBCachedImageTheme(height: 45)]),
          child: Center(
            child: WBCachedImage(
              imageUrl: null,
              width: 0,
              config: WBCachedImageTheme(borderRadius: BorderRadius.zero),
            ),
          ),
        ),
        components: const [
          WBCachedImageTheme(
            width: 80,
            height: 20,
            borderRadius: BorderRadius.all(Radius.circular(12)),
            fallback: Text('fallback'),
          ),
        ],
      ),
    );
    expect(
      tester.widget<ClipRRect>(find.byType(ClipRRect)).borderRadius,
      BorderRadius.zero,
    );
    expect(tester.getSize(find.byType(WBCachedImage)), const Size(0, 45));
    expect(find.text('fallback'), findsOneWidget);
  });
  testWidgets('image instance fallback beats configuration', (tester) async {
    await tester.pumpWidget(
      host(
        const WBCachedImage(imageUrl: null, fallback: Text('local')),
        components: const [WBCachedImageTheme(fallback: Text('global'))],
      ),
    );
    expect(find.text('local'), findsOneWidget);
    expect(find.text('global'), findsNothing);
    await tester.pumpWidget(
      host(const WBCachedImage(imageUrl: null, config: WBCachedImageTheme())),
    );
    expect(find.byIcon(Icons.broken_image_outlined), findsOneWidget);
    expect(
      tester.widget<ClipRRect>(find.byType(ClipRRect)).borderRadius,
      BorderRadius.zero,
    );
  });
  testWidgets('Lottie false and reduced motion override configured animation', (
    tester,
  ) async {
    bool? moving;
    Widget animation(bool disable, bool? animate) => host(
      MediaQuery(
        data: MediaQueryData(disableAnimations: disable),
        child: Center(
          child: WBLottieProgress(
            animate: animate,
            animationBuilder: (_, value) {
              moving = value;
              return const Text('animation');
            },
          ),
        ),
      ),
      components: const [
        WBLottieProgressTheme(width: 80, height: 60, animate: true),
      ],
    );
    await tester.pumpWidget(animation(false, false));
    expect(moving, false);
    expect(tester.getSize(find.byType(WBLottieProgress)), const Size(80, 60));
    await tester.pumpWidget(animation(true, true));
    expect(moving, false);
  });
  testWidgets(
    'metadata theme updates do not reread source and local style wins',
    (tester) async {
      final source = CountingInfo();
      Widget version(Color color, {TextStyle? local}) => host(
        WBAppVersion(source: source, style: local),
        components: [
          WBAppVersionTheme(
            style: TextStyle(color: color),
            textAlign: TextAlign.end,
          ),
        ],
      );
      await tester.pumpWidget(version(Colors.red));
      await tester.pump();
      expect(
        tester.widget<Text>(find.text('2.1 (7)')).style?.color,
        Colors.red,
      );
      await tester.pumpWidget(
        version(Colors.blue, local: const TextStyle(color: Colors.green)),
      );
      await tester.pump();
      expect(
        tester.widget<Text>(find.text('2.1 (7)')).style?.color,
        Colors.green,
      );
      expect(
        tester.widget<Text>(find.text('2.1 (7)')).textAlign,
        TextAlign.end,
      );
      expect(source.reads, 1);
    },
  );
  testWidgets('powered by preserves zero spacing and caller action', (
    tester,
  ) async {
    var taps = 0;
    await tester.pumpWidget(
      host(
        WBPoweredBy(
          label: 'Host',
          spacing: 0,
          config: const WBPoweredByTheme(runSpacing: 3),
          onTap: () => taps++,
        ),
        components: const [
          WBPoweredByTheme(spacing: 20, style: TextStyle(color: Colors.red)),
        ],
      ),
    );
    expect(tester.widget<Wrap>(find.byType(Wrap)).spacing, 0);
    expect(tester.widget<Wrap>(find.byType(Wrap)).runSpacing, 3);
    expect(tester.widget<Text>(find.text('Host')).style?.color, Colors.red);
    await tester.tap(find.text('Host'));
    expect(taps, 1);
  });
  testWidgets(
    'environment false overrides theme without changing controller ownership',
    (tester) async {
      final controller = WBEnvironmentController(
        environments: [
          WBEnvironment(
            id: 'prod',
            label: 'Production',
            baseUri: Uri.parse('https://example.com'),
          ),
        ],
        initialEnvironmentId: 'prod',
      );
      await tester.pumpWidget(
        host(
          WBEnvironmentSwitcher(
            controller: controller,
            label: 'Environment',
            isExpanded: false,
            decoration: const InputDecoration(helperText: 'local'),
          ),
          components: const [
            WBEnvironmentSwitcherTheme(isExpanded: true, iconSize: 30),
          ],
        ),
      );
      final dropdown = tester.widget<DropdownButton<String>>(
        find.byType(DropdownButton<String>),
      );
      expect(dropdown.isExpanded, false);
      expect(dropdown.iconSize, 30);
      expect(dropdown.value, 'prod');
      expect(find.text('local'), findsOneWidget);
      await tester.pumpWidget(const SizedBox());
      expect(controller.selected.id, 'prod');
      controller.dispose();
    },
  );
  testWidgets('phone forwards options and local picker overrides', (
    tester,
  ) async {
    await tester.pumpWidget(
      host(
        const WBPhoneField(
          title: 'Phone',
          decoration: InputDecoration(helperText: 'local helper'),
          options: WBInputOptions(
            textInputAction: TextInputAction.next,
            cursorWidth: 4,
          ),
          countryPickerConfig: WBCountryPickerTheme(
            showFlag: false,
            padding: EdgeInsets.zero,
          ),
        ),
        components: const [
          WBCountryPickerTheme(showFlag: true, flagWidth: 20, hideSearch: true),
        ],
      ),
    );
    await tester.runAsync(
      () => rootBundle.load('packages/country_code_picker/src/i18n/en.json'),
    );
    await tester.pumpAndSettle();
    final picker = tester.widget<CountryCodePicker>(
      find.byType(CountryCodePicker),
    );
    expect(picker.showFlag, false);
    expect(picker.flagWidth, 20);
    expect(picker.hideSearch, true);
    expect(picker.padding, EdgeInsets.zero);
    final editor = tester.widget<EditableText>(find.byType(EditableText));
    expect(editor.textInputAction, TextInputAction.next);
    expect(editor.cursorWidth, 4);
    expect(editor.textDirection, TextDirection.ltr);
    expect(find.text('local helper'), findsOneWidget);
  });
}
