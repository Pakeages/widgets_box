import 'package:widgets_box/src/foundation/theme/wb_welcome_theme.dart';
import 'package:widgets_box/src/foundation/theme/wb_theme.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgets_box/src/foundation/localization/wb_localizations.dart';

/// Greeting content with explicit time; the host owns avatar and date formatting.
class WBWelcome extends StatelessWidget {
  final double? spacing;
  final TextStyle? dateStyle;
  final TextStyle? greetingStyle;
  final String displayName;
  final DateTime reference;
  final String? dateLabel;
  final Widget? leading;
  final Widget? trailing;
  final VoidCallback? onTap;
  const WBWelcome({
    this.spacing,
    this.dateStyle,
    this.greetingStyle,
    super.key,
    required this.displayName,
    required this.reference,
    this.dateLabel,
    this.leading,
    this.trailing,
    this.onTap,
  });
  @override
  Widget build(BuildContext context) {
    final config = WBTheme.of(context).component<WBWelcomeTheme>();
    final spacing =
        this.spacing ??
        config?.spacing ??
        WBTheme.of(context).tokens.gapOverride ??
        WBTheme.of(context).tokens.gap;
    final dateStyle =
        config?.dateStyle?.merge(this.dateStyle) ?? this.dateStyle;
    final greetingStyle =
        config?.greetingStyle?.merge(this.greetingStyle) ?? this.greetingStyle;
    final strings = WBLocalizations.of(context);
    final greeting = reference.hour < 12
        ? strings.goodMorning
        : reference.hour < 17
        ? strings.goodAfternoon
        : strings.goodEvening;
    return InkWell(
      onTap: onTap,
      child: Row(
        children: [
          if (leading != null) ...[leading!, SizedBox(width: spacing)],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                if (dateLabel != null)
                  Text(
                    dateLabel!,
                    style: dateStyle ?? Theme.of(context).textTheme.bodySmall,
                  ),
                Text(
                  '$greeting \u2068$displayName\u2069',
                  style:
                      greetingStyle ?? Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
          ),
          ?trailing,
        ],
      ),
    );
  }
}
