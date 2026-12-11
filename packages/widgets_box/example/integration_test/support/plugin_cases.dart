import 'dart:convert';
import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:lottie/lottie.dart';
import 'package:widgets_box/widgets_box.dart';
import 'package:widgets_box_app_tools/widgets_box_app_tools.dart';
import 'package:widgets_box_shorebird/widgets_box_shorebird.dart';
import 'package:widgets_box_gallery/gallery/components_gallery.dart';
import 'package:widgets_box_gallery/gallery/gallery_strings.dart';

import 'native_host.dart';

void registerPluginCases(IntegrationTestWidgetsFlutterBinding binding) {
  for (final arabic in [false, true]) {
    for (final dark in [false, true]) {
      final tag = '${arabic ? 'ar' : 'en'}-${dark ? 'dark' : 'light'}';
      testWidgets(
        'native country dialog search selection and phone entry $tag',
        (t) async {
          String? selected;
          final title = arabic ? 'رقم الجوال' : 'Phone number';
          await mount(
            t,
            SingleChildScrollView(
              child: WBPhoneField(
                title: title,
                onCountryChanged: (code) => selected = code,
              ),
            ),
            arabic: arabic,
            dark: dark,
          );
          await until(t, () => find.text('+966').evaluate().isNotEmpty);
          await visibleTap(t, find.text('+966'));
          await until(
            t,
            () => find.byType(EditableText).evaluate().length >= 2,
          );
          final search = find.byType(EditableText).last;
          await t.enterText(search, '+20');
          await t.pump(const Duration(milliseconds: 300));
          await capture(binding, t, 'countries-$tag');
          await visibleTap(
            t,
            find.textContaining(arabic ? 'مصر' : 'Egypt').last,
          );
          await until(t, () => selected == 'EG');
          final input = find.descendant(
            of: find.byType(WBPhoneField),
            matching: find.byType(TextFormField),
          );
          await visibleTap(t, input);
          await t.enterText(input, '01012345678');
          expect(
            t
                .widget<EditableText>(
                  find.descendant(
                    of: find.byType(WBPhoneField),
                    matching: find.byType(EditableText),
                  ),
                )
                .controller
                .text,
            '01012345678',
          );
          expect(find.text('+20'), findsOneWidget);
          expect(t.takeException(), isNull);
          await t.pumpWidget(const SizedBox());
        },
      );
    }
  }
  testWidgets('native metadata and standard Flutter Shorebird absence', (
    t,
  ) async {
    final info = await const PackageInfoSource().read();
    expect(info.packageName, 'com.example.example');
    expect(info.version, '1.0.0');
    expect(info.buildNumber, '1');
    binding.reportData = {
      ...?binding.reportData,
      'nativeMetadata': {
        'platform': Platform.operatingSystem,
        'package': info.packageName,
        'version': info.version,
        'build': info.buildNumber,
      },
    };
    expect(await const ShorebirdPatchSource().readCurrentPatch(), isNull);
    await mount(
      t,
      const Column(
        children: [
          WBAppVersion(source: PackageInfoSource()),
          WBPatchCaption(fallback: Text('No installed patch')),
        ],
      ),
    );
    await until(t, () => find.text('No installed patch').evaluate().isNotEmpty);
    await until(t, () => find.textContaining('1.0.0').evaluate().isNotEmpty);
    await capture(binding, t, 'native-metadata');
    expect(t.takeException(), isNull);
  });
  testWidgets('native date dropdown environment and restart', (t) async {
    DateTime? chosen;
    String? dropdownSelection;
    final controller = WBEnvironmentController(
      environments: [
        WBEnvironment(
          id: 'production',
          label: 'Production',
          baseUri: Uri.parse('https://production.invalid'),
        ),
        WBEnvironment(
          id: 'sandbox',
          label: 'Sandbox',
          baseUri: Uri.parse('https://sandbox.invalid'),
        ),
      ],
      initialEnvironmentId: 'production',
    );
    addTearDown(controller.dispose);
    await mount(
      t,
      SingleChildScrollView(
        child: Column(
          children: [
            WBDateField(
              value: DateTime(2026, 12, 11),
              onChanged: (date) => chosen = date,
            ),
            WBDropdownField<String>(
              options: const ['One', 'Two'],
              onChanged: (value) => dropdownSelection = value,
            ),
            WBEnvironmentSwitcher(controller: controller, label: 'Environment'),
          ],
        ),
      ),
    );
    await visibleTap(t, find.byType(WBDateField));
    await until(t, () => find.text('OK').evaluate().isNotEmpty);
    await visibleTap(t, find.text('OK'));
    expect(chosen, DateTime(2026, 12, 11));
    await visibleTap(t, find.byType(WBDropdownField<String>));
    await visibleTap(t, find.text('Two').last);
    expect(dropdownSelection, 'Two');
    await visibleTap(t, find.byType(WBEnvironmentSwitcher));
    await visibleTap(t, find.text('Sandbox').last);
    await until(t, () => controller.selected.id == 'sandbox');
    var mounts = 0;
    await mount(
      t,
      WBAppRestarter(child: _RestartProbe(onMount: () => mounts++)),
    );
    await visibleTap(t, find.text('Restart'));
    expect(mounts, 2);
    expect(t.takeException(), isNull);
    await t.pumpWidget(const SizedBox());
  });
  registerMediaCase(binding);
  testWidgets('native narrow enlarged Arabic form remains reachable', (
    t,
  ) async {
    await mount(
      t,
      const SingleChildScrollView(
        child: ComponentsGallery(strings: GalleryStrings(true)),
      ),
      arabic: true,
      dark: true,
      scale: 1.6,
    );
    await visibleTap(t, find.text('حفظ التغييرات'));
    expect(find.text('تم حفظ التغييرات'), findsOneWidget);
    await capture(binding, t, 'ar-dark-enlarged');
    expect(t.takeException(), isNull);
    await t.pumpWidget(const SizedBox());
  });
  testWidgets('native attribution handles an unregistered URI failure', (
    t,
  ) async {
    Object? launchError;
    await mount(
      t,
      WBPoweredBy(
        label: 'Native URI probe',
        uri: Uri.parse('widgets-box-qa-never-registered://probe'),
        onOpenUri: wbLaunchExternalUri,
        onError: (error) => launchError = error,
      ),
    );
    await visibleTap(t, find.text('Native URI probe'));
    await until(
      t,
      () => launchError != null,
      reason: 'host receives native launch failure',
    );
    expect(t.takeException(), isNull);
    binding.reportData = {
      ...?binding.reportData,
      'unregisteredUriHandled': true,
    };
  });
}

void registerMediaCase(IntegrationTestWidgetsFlutterBinding binding) {
  testWidgets('native network image disk cache local file SVG and Lottie', (
    t,
  ) async {
    final png = base64Decode(
      'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR4nGNQSLjwHwAERAJQ7Pw/WAAAAABJRU5ErkJggg==',
    );
    var rasterRequests = 0;
    final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    final subscription = server.listen((request) async {
      request.response.headers.set(
        HttpHeaders.cacheControlHeader,
        'public, max-age=3600',
      );
      if (request.uri.path.endsWith('.svg')) {
        request.response.headers.contentType = ContentType('image', 'svg+xml');
        request.response.write(
          '<svg xmlns="http://www.w3.org/2000/svg" width="20" height="20"><rect width="20" height="20" fill="green"/></svg>',
        );
      } else {
        rasterRequests++;
        request.response.headers.contentType = ContentType('image', 'png');
        request.response.add(png);
      }
      await request.response.close();
    });
    addTearDown(() async {
      await subscription.cancel();
      await server.close(force: true);
    });
    final url = 'http://127.0.0.1:${server.port}/pixel.png';
    Widget raster() => WBCachedImage(
      imageUrl: url,
      width: 80,
      height: 80,
      errorWidget: const Text('Image error'),
    );
    bool decoded() => find
        .byType(RawImage)
        .evaluate()
        .any((element) => (element.widget as RawImage).image != null);
    await mount(t, raster());
    await until(
      t,
      () => decoded() || find.text('Image error').evaluate().isNotEmpty,
      reason: 'network raster completed',
      timeout: const Duration(seconds: 45),
    );
    expect(
      decoded(),
      isTrue,
      reason: 'raster decoded; server requests: $rasterRequests',
    );
    expect(rasterRequests, 1);
    await t.pumpWidget(const SizedBox());
    await t.pump();
    PaintingBinding.instance.imageCache.clear();
    PaintingBinding.instance.imageCache.clearLiveImages();
    await mount(t, raster());
    await until(t, decoded, reason: 'disk-cached raster decoded');
    expect(
      rasterRequests,
      1,
      reason: 'second decode must use native disk cache',
    );
    final directory = await Directory.systemTemp.createTemp(
      'widgets-box-native-',
    );
    addTearDown(() => directory.delete(recursive: true));
    final file = await File('${directory.path}/pixel.png').writeAsBytes(png);
    await mount(t, WBCachedImage(imageUrl: file.path, width: 80, height: 80));
    await until(t, decoded, reason: 'sandbox file image decoded');
    await mount(
      t,
      WBCachedImage(
        imageUrl: 'http://127.0.0.1:${server.port}/icon.svg',
        width: 80,
        height: 80,
        placeholder: const Text('SVG pending'),
        errorWidget: const Text('SVG error'),
      ),
    );
    await until(t, () => find.text('SVG pending').evaluate().isEmpty);
    expect(find.text('SVG error'), findsNothing);
    await mount(
      t,
      const WBLottieProgress(
        asset: 'integration_test/assets/pulse.json',
        width: 80,
        height: 80,
        fallback: Text('Lottie error'),
      ),
    );
    await until(
      t,
      () => find
          .byType(RawLottie)
          .evaluate()
          .any((element) => (element.widget as RawLottie).composition != null),
      reason: 'actual Lottie asset parsed',
    );
    expect(find.text('Lottie error'), findsNothing);
    await capture(binding, t, 'native-animation');
    expect(t.takeException(), isNull);
    await t.pumpWidget(const SizedBox());
    binding.reportData = {
      ...?binding.reportData,
      'nativeMedia': {
        'rasterNetworkRequests': rasterRequests,
        'diskCacheReused': rasterRequests == 1,
        'localFile': true,
        'svg': true,
        'lottie': true,
      },
    };
  });
}

class _RestartProbe extends StatefulWidget {
  final VoidCallback onMount;
  const _RestartProbe({required this.onMount});
  @override
  State<_RestartProbe> createState() => _RestartProbeState();
}

class _RestartProbeState extends State<_RestartProbe> {
  @override
  void initState() {
    super.initState();
    widget.onMount();
  }

  @override
  Widget build(BuildContext context) => WBButton(
    label: 'Restart',
    onPressed: () => WBAppRestarter.restart(context),
  );
}
