import 'wb_app_info.dart';

abstract interface class WBAppInfoSource {
  Future<WBAppInfo> read();
}
