import 'package:material_ui/material_ui.dart';
import 'package:widgets_box/widgets_box.dart';

import '../theme/wb_app_version_theme.dart';

import 'wb_app_info.dart';
import 'wb_app_info_source.dart';
import 'package_info_source.dart';

class WBAppVersion extends StatefulWidget {
  const WBAppVersion({
    super.key,
    this.config,
    this.source = const PackageInfoSource(),
    this.builder,
    this.style,
    this.textAlign,
    this.overflow,
    this.maxLines,
    this.loading,
    this.errorFallback,
    this.loadingBuilder,
    this.errorBuilder,
  });
  final WBAppVersionTheme? config;
  final TextStyle? style;
  final TextAlign? textAlign;
  final TextOverflow? overflow;
  final int? maxLines;
  final WBAppInfoSource source;
  final Widget Function(BuildContext, WBAppInfo)? builder;
  final Widget? loading, errorFallback;
  final WidgetBuilder? loadingBuilder;
  final Widget Function(BuildContext, Object)? errorBuilder;
  @override
  State<WBAppVersion> createState() => _WBAppVersionState();
}

class _WBAppVersionState extends State<WBAppVersion> {
  late Future<WBAppInfo> _result;
  @override
  void initState() {
    super.initState();
    _read();
  }

  void _read() {
    _result = Future.sync(widget.source.read);
  }

  @override
  void didUpdateWidget(covariant WBAppVersion oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.source != widget.source) _read();
  }

  @override
  Widget build(BuildContext context) => FutureBuilder<WBAppInfo>(
    future: _result,
    builder: (context, snapshot) {
      final settings =
          (WBTheme.of(context).component<WBAppVersionTheme>() ??
                  const WBAppVersionTheme())
              .merge(widget.config);
      if (snapshot.connectionState != ConnectionState.done) {
        return widget.loadingBuilder?.call(context) ??
            widget.loading ??
            settings.loading ??
            const SizedBox.shrink();
      }
      if (snapshot.hasError) {
        return widget.errorBuilder?.call(context, snapshot.error!) ??
            widget.errorFallback ??
            settings.errorFallback ??
            const SizedBox.shrink();
      }
      final info = snapshot.requireData;
      return widget.builder?.call(context, info) ??
          Text(
            '${info.version} (${info.buildNumber})',
            style:
                widget.style ??
                settings.style ??
                Theme.of(context).textTheme.bodySmall,
            textAlign: widget.textAlign ?? settings.textAlign,
            overflow: widget.overflow ?? settings.overflow,
            maxLines: widget.maxLines ?? settings.maxLines,
          );
    },
  );
}
