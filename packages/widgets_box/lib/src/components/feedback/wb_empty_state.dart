import 'package:widgets_box/src/foundation/theme/wb_empty_state_theme.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgets_box/src/components/buttons/wb_button.dart';
import 'package:widgets_box/src/foundation/localization/wb_localizations.dart';
import 'package:widgets_box/src/foundation/theme/wb_theme.dart';

class WBEmptyState extends StatelessWidget {
  final double? spacing;
  final TextAlign? textAlign;
  final TextStyle? subtitleStyle;
  final TextStyle? titleStyle;
  final String? title;
  final String? subtitle;
  final Widget? illustration;
  final Widget? action;
  final VoidCallback? onRetry;
  final String? retryLabel;
  final EdgeInsetsGeometry? padding;
  const WBEmptyState({
    this.spacing,
    this.textAlign,
    this.subtitleStyle,
    this.titleStyle,
    super.key,
    this.title,
    this.subtitle,
    this.illustration,
    this.action,
    this.onRetry,
    this.retryLabel,
    this.padding,
  });
  Widget toSliver() => SliverFillRemaining(hasScrollBody: false, child: this);
  @override
  Widget build(BuildContext context) {
    final tokens = WBTheme.of(context).tokens;
    final config = WBTheme.of(context).component<WBEmptyStateTheme>();
    final illustration = this.illustration ?? config?.illustration;
    final spacing = this.spacing ?? config?.spacing ?? tokens.gap;
    final textAlign = this.textAlign ?? config?.textAlign ?? TextAlign.center;
    final subtitleStyle =
        config?.subtitleStyle?.merge(this.subtitleStyle) ?? this.subtitleStyle;
    final titleStyle =
        config?.titleStyle?.merge(this.titleStyle) ?? this.titleStyle;
    final padding =
        this.padding ?? config?.padding ?? WBTheme.of(context).contentPadding;

    final strings = WBLocalizations.of(context);

    return Center(
      child: Padding(
        padding: padding ?? tokens.cardPadding,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (illustration != null) ...[
              illustration,
              SizedBox(height: spacing),
            ],
            Text(
              title ?? strings.noDataFound,
              textAlign: textAlign,
              style: titleStyle ?? Theme.of(context).textTheme.bodyLarge,
            ),
            if (subtitle != null) ...[
              SizedBox(height: spacing),
              Text(subtitle!, textAlign: textAlign, style: subtitleStyle),
            ],
            if (action != null) ...[
              SizedBox(height: spacing),
              action!,
            ] else if (onRetry != null) ...[
              SizedBox(height: spacing),
              WBButton(label: retryLabel ?? strings.retry, onPressed: onRetry),
            ],
          ],
        ),
      ),
    );
  }
}
