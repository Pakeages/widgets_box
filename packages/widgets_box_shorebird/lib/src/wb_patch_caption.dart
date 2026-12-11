import 'package:material_ui/material_ui.dart';
import 'package:widgets_box/widgets_box.dart';

import 'wb_patch_caption_theme.dart';

import 'shorebird_patch_source.dart';

class WBPatchCaption extends StatefulWidget {
  const WBPatchCaption({
    super.key,
    this.config,
    this.source = const ShorebirdPatchSource(),
    this.builder,
    this.style,
    this.textAlign,
    this.overflow,
    this.maxLines,
    this.fallback,
  });
  final WBPatchCaptionTheme? config;
  final TextStyle? style;
  final TextAlign? textAlign;
  final TextOverflow? overflow;
  final int? maxLines;
  final WBShorebirdPatchSource source;
  final Widget Function(BuildContext, int)? builder;
  final Widget? fallback;
  @override
  State<WBPatchCaption> createState() => _WBPatchCaptionState();
}

class _WBPatchCaptionState extends State<WBPatchCaption> {
  late Future<int?> _patch;
  @override
  void initState() {
    super.initState();
    _read();
  }

  void _read() {
    _patch = Future.sync(widget.source.readCurrentPatch);
  }

  @override
  void didUpdateWidget(covariant WBPatchCaption oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.source != widget.source) _read();
  }

  @override
  Widget build(BuildContext context) => FutureBuilder<int?>(
    future: _patch,
    builder: (context, snapshot) {
      final settings =
          (WBTheme.of(context).component<WBPatchCaptionTheme>() ??
                  const WBPatchCaptionTheme())
              .merge(widget.config);
      final number = snapshot.data;
      if (snapshot.connectionState != ConnectionState.done ||
          snapshot.hasError ||
          number == null ||
          number < 1) {
        return widget.fallback ?? settings.fallback ?? const SizedBox.shrink();
      }
      return widget.builder?.call(context, number) ??
          Text(
            '$number',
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
