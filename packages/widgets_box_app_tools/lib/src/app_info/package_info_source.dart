import 'package:package_info_plus/package_info_plus.dart';

import 'wb_app_info.dart';
import 'wb_app_info_source.dart';

class PackageInfoSource implements WBAppInfoSource {
  const PackageInfoSource();
  @override
  Future<WBAppInfo> read() async {
    final info = await PackageInfo.fromPlatform();
    return WBAppInfo(
      appName: info.appName,
      packageName: info.packageName,
      version: info.version,
      buildNumber: info.buildNumber,
    );
  }
}
