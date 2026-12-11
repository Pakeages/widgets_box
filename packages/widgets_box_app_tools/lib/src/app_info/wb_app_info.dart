import 'package:flutter/foundation.dart';

@immutable
class WBAppInfo {
  const WBAppInfo({
    required this.appName,
    required this.packageName,
    required this.version,
    required this.buildNumber,
  });
  final String appName;
  final String packageName;
  final String version;
  final String buildNumber;
}
