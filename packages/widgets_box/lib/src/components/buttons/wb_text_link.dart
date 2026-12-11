import 'package:widgets_box/src/foundation/theme/wb_theme.dart';
import 'package:widgets_box/src/foundation/theme/wb_text_link_theme.dart';
import 'package:material_ui/material_ui.dart';

/// An inline prompt with a tappable trailing action — the
/// "Don't have an account? Sign up" row every app re-implements.
///
/// [text] is the muted lead-in and [actionText] is the emphasized, tappable
/// portion. Both are caller-provided (already localized).
class WBTextLink extends StatelessWidget {
  final String text;
  final String actionText;
  final VoidCallback? onTap;
  final TextStyle? textStyle;
  final TextStyle? actionStyle;
  final Color? actionColor;
  final MainAxisAlignment? alignment;
  final WBTextLinkTheme? configuration;
  final double? spacing;

  const WBTextLink({
    super.key,
    required this.text,
    required this.actionText,
    this.onTap,
    this.textStyle,
    this.actionStyle,
    this.actionColor,
    this.alignment,
    this.configuration,
    this.spacing,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final config =
        (WBTheme.of(context).component<WBTextLinkTheme>() ??
                const WBTextLinkTheme())
            .merge(configuration);
    final baseStyle = theme.textTheme.bodyMedium
        ?.copyWith(color: theme.hintColor)
        .merge(config.textStyle)
        .merge(textStyle);
    var linkStyle = theme.textTheme.bodyMedium
        ?.copyWith(
          color: config.actionColor ?? theme.colorScheme.primary,
          fontWeight: FontWeight.w700,
        )
        .merge(config.actionStyle)
        .merge(actionStyle);
    if (actionColor != null) {
      linkStyle = linkStyle?.copyWith(color: actionColor);
    }

    return Row(
      mainAxisAlignment:
          alignment ?? config.alignment ?? MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        Flexible(child: Text(text, style: baseStyle)),
        SizedBox(width: spacing ?? config.spacing ?? 4),
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onTap,
          child: Padding(
            padding: config.actionPadding ?? EdgeInsets.zero,
            child: Text(actionText, style: linkStyle),
          ),
        ),
      ],
    );
  }
}
