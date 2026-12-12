import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:widgets_box/widgets_box.dart';

class NativeHost extends StatelessWidget {
  final Widget child;
  final bool arabic;
  final bool dark;
  final double scale;
  const NativeHost({
    super.key,
    required this.child,
    this.arabic = false,
    this.dark = false,
    this.scale = 1,
  });
  @override
  Widget build(BuildContext context) => MaterialApp(
    locale: Locale(arabic ? 'ar' : 'en'),
    supportedLocales: WBLocalizations.supportedLocales,
    localizationsDelegates: WBLocalizations.delegates,
    theme: ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xFF2563EB),
        brightness: dark ? Brightness.dark : Brightness.light,
      ),
    ),
    builder: (context, child) => MediaQuery(
      data: MediaQuery.of(context)
          .copyWith(textScaler: TextScaler.linear(scale)),
      child: WBTheme(
        data: const WBThemeData(
          toasts: WBToastTheme(duration: Duration(minutes: 2)),
        ),
        child: child!,
      ),
    ),
    home: WBToastHost(
      child: Scaffold(body: SafeArea(child: child)),
    ),
  );
}

Future<void> mount(
  WidgetTester tester,
  Widget child, {
  bool arabic = false,
  bool dark = false,
  double scale = 1,
}) async {
  await tester.pumpWidget(const SizedBox());
  await tester.pump();
  await tester.pumpWidget(
    NativeHost(arabic: arabic, dark: dark, scale: scale, child: child),
  );
  await tester.pump(const Duration(milliseconds: 300));
}

Future<void> until(
  WidgetTester tester,
  bool Function() condition, {
  String reason = 'native condition',
  Duration timeout = const Duration(seconds: 15),
}) async {
  final end = DateTime.now().add(timeout);
  while (!condition() && DateTime.now().isBefore(end)) {
    await tester.pump(const Duration(milliseconds: 100));
  }
  expect(condition(), isTrue, reason: reason);
}

Future<void> visibleTap(
  WidgetTester tester,
  Finder finder, {
  double alignment = 0,
}) async {
  await Scrollable.ensureVisible(tester.element(finder), alignment: alignment);
  await tester.pump(const Duration(milliseconds: 300));
  await until(
    tester,
    () => finder.hitTestable().evaluate().isNotEmpty,
    reason: 'target is reachable',
  );
  await tester.tap(finder.hitTestable());
  await tester.pump(const Duration(milliseconds: 300));
}

Future<void> capture(
  IntegrationTestWidgetsFlutterBinding binding,
  WidgetTester tester,
  String name,
) async {
  await tester.pump(const Duration(milliseconds: 200));
  await binding.takeScreenshot('${Platform.operatingSystem}-$name');
}
