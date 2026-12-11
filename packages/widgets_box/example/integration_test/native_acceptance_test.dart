import 'support/configuration_case.dart';

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:widgets_box/widgets_box.dart';

import 'support/gallery_cases.dart';
import 'support/plugin_cases.dart';

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() async {
    await WBDateFormatter.initializeLocale('ar');
    await WBDateFormatter.initializeLocale('en');
    if (Platform.isAndroid) await binding.convertFlutterSurfaceToImage();
  });
  registerGalleryCases(binding);
  registerConfigurationCase(binding);
  registerPluginCases(binding);
}
