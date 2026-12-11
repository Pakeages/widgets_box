import 'package:material_ui/material_ui.dart';
import 'package:widgets_box/widgets_box.dart';

import '../theme/wb_powered_by_theme.dart';

import 'package:url_launcher/url_launcher.dart';

/// Explicit adapter: the host controls the destination and error presentation.
Future<bool> wbLaunchExternalUri(Uri uri) =>
    launchUrl(uri, mode: LaunchMode.externalApplication);

class WBPoweredBy extends StatelessWidget {
  const WBPoweredBy({
    super.key,
    this.config,
    required this.label,
    this.mark,
    this.style,
    this.spacing,
    this.runSpacing,
    this.alignment,
    this.padding,
    this.borderRadius,
    this.splashColor,
    this.focusColor,
    this.hoverColor,

    this.onTap,
    this.uri,
    this.onOpenUri,
    this.onError,
  }) : assert(onTap == null || uri == null),
       assert(uri == null || onOpenUri != null);
  final WBPoweredByTheme? config;
  final String label;
  final TextStyle? style;
  final double? spacing;
  final double? runSpacing;
  final WrapAlignment? alignment;
  final EdgeInsetsGeometry? padding;
  final BorderRadius? borderRadius;
  final Color? splashColor;
  final Color? focusColor;
  final Color? hoverColor;

  final Widget? mark;
  final VoidCallback? onTap;
  final Uri? uri;
  final Future<bool> Function(Uri)? onOpenUri;
  final void Function(Object)? onError;
  @override
  Widget build(BuildContext context) {
    final settings =
        (WBTheme.of(context).component<WBPoweredByTheme>() ??
                const WBPoweredByTheme())
            .merge(config);
    final content = Padding(
      padding: padding ?? settings.padding ?? EdgeInsets.zero,
      child: Wrap(
        alignment: alignment ?? settings.alignment ?? WrapAlignment.center,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: spacing ?? settings.spacing ?? 4,
        runSpacing: runSpacing ?? settings.runSpacing ?? 0,
        children: [
          Text(
            label,
            style:
                style ??
                settings.style ??
                Theme.of(context).textTheme.bodySmall,
          ),
          ?mark,
        ],
      ),
    );
    if (onTap == null && uri == null) return content;
    return InkWell(
      borderRadius: borderRadius ?? settings.borderRadius,
      splashColor: splashColor ?? settings.splashColor,
      focusColor: focusColor ?? settings.focusColor,
      hoverColor: hoverColor ?? settings.hoverColor,
      onTap: () async {
        if (onTap != null) {
          onTap!();
          return;
        }
        try {
          final opened = await onOpenUri!(uri!);
          if (!opened) onError?.call(StateError('Could not open URI'));
        } catch (error) {
          onError?.call(error);
        }
      },
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 44, minWidth: 44),
        child: Center(widthFactor: 1, heightFactor: 1, child: content),
      ),
    );
  }
}
