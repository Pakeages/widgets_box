import 'dart:convert';
import 'dart:io';

import 'package:integration_test/integration_test_driver_extended.dart';

Future<void> main() async {
  final destination = Directory(
    Platform.environment['WIDGETS_BOX_QA_OUTPUT'] ??
        '/tmp/widgets-box-native-20261211/screenshots',
  );
  await destination.create(recursive: true);
  await integrationDriver(
    onScreenshot: (name, bytes, [args]) async {
      await File('${destination.path}/$name.png').writeAsBytes(bytes);
      return bytes.isNotEmpty;
    },
    responseDataCallback: (data) async {
      final summary = Map<String, dynamic>.from(data ?? {})
        ..remove('screenshots');
      await File('${destination.path}/native-results.json')
          .writeAsString(const JsonEncoder.withIndent('  ').convert(summary));
    },
    writeResponseOnFailure: true,
  );
}
