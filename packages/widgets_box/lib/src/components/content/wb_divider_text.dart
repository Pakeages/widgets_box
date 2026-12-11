import 'package:widgets_box/src/foundation/theme/wb_theme.dart';
import 'package:widgets_box/src/foundation/theme/wb_divider_text_theme.dart';
import 'package:material_ui/material_ui.dart';

/// A horizontal divider with a centered label — the "──── OR ────" separator
/// every app hand-rolls between form sections and auth options.
class WBDividerText extends StatelessWidget {
  final String text;
  final TextStyle? textStyle;
  final Color? lineColor;
  final double? thickness;
  final double? spacing;
  final EdgeInsetsGeometry? padding;

  const WBDividerText({
    super.key,
    required this.text,
    this.textStyle,
    this.lineColor,
    this.thickness,
    this.spacing,
    this.padding,
  });

  /// A pre-filled `OR`-style separator. Pass a localized [text] (e.g.
  /// `'or'.tr()`); defaults to `'OR'`.
  const WBDividerText.or({
    Key? key,
    String text = 'OR',
    TextStyle? textStyle,
    Color? lineColor,
    double? thickness,
    double? spacing,
    EdgeInsetsGeometry? padding,
  }) : this(
         key: key,
         text: text,
         textStyle: textStyle,
         lineColor: lineColor,
         thickness: thickness,
         spacing: spacing,
         padding: padding,
       );

  @override
  Widget build(BuildContext context) {
    final config = WBTheme.of(context).component<WBDividerTextTheme>();
    final textStyle =
        config?.textStyle?.merge(this.textStyle) ?? this.textStyle;
    final lineColor = this.lineColor ?? config?.lineColor;
    final thickness = this.thickness ?? config?.thickness ?? 1;
    final spacing =
        this.spacing ??
        config?.spacing ??
        WBTheme.of(context).tokens.gapOverride ??
        12;
    final padding = this.padding ?? config?.padding ?? EdgeInsets.zero;

    final theme = Theme.of(context);
    final line = Expanded(
      child: Divider(
        color: lineColor ?? theme.dividerColor,
        thickness: thickness,
      ),
    );
    return Padding(
      padding: padding,
      child: Row(
        children: [
          line,
          Padding(
            padding: EdgeInsets.symmetric(horizontal: spacing),
            child: Text(
              text,
              style:
                  textStyle ??
                  theme.textTheme.bodySmall?.copyWith(color: theme.hintColor),
            ),
          ),
          line,
        ],
      ),
    );
  }
}
