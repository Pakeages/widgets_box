import 'package:widgets_box_app_tools/widgets_box_app_tools.dart';

class RegressionAppInfoSource implements WBAppInfoSource {
  const RegressionAppInfoSource(this.info);
  final WBAppInfo info;
  @override
  Future<WBAppInfo> read() async => info;
}
