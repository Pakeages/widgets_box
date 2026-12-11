import 'package:widgets_box/src/foundation/theme/wb_theme.dart';
import 'package:widgets_box/src/foundation/theme/overlays_input_state_themes.dart';
import 'package:material_ui/material_ui.dart';

/// A form-field label with an optional required asterisk — the
/// `HeaderFieldWidget` every app re-implements above inputs.
class WBFieldLabel extends StatelessWidget {
  final String text;
  final bool isRequired;
  final TextStyle? style;
  final Color? requiredColor;
  final Widget? trailing;
  final EdgeInsetsGeometry? padding;
  final WBFieldLabelTheme? configuration;

  const WBFieldLabel(
    this.text, {
    super.key,
    this.isRequired = false,
    this.style,
    this.requiredColor,
    this.trailing,
    this.padding,
    this.configuration,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final config =
        (WBTheme.of(context).component<WBFieldLabelTheme>() ??
                const WBFieldLabelTheme())
            .merge(configuration);
    final labelStyle =
        style ??
        config.style ??
        theme.textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w600);
    return Padding(
      padding: padding ?? config.padding ?? const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          Flexible(child: Text(text, style: labelStyle)),
          if (isRequired && config.spacing != null)
            SizedBox(width: config.spacing),
          if (isRequired)
            Text(
              ' *',
              style: labelStyle?.copyWith(
                color:
                    requiredColor ??
                    config.requiredColor ??
                    theme.colorScheme.error,
              ),
            ),
          if (trailing != null) ...[const Spacer(), trailing!],
        ],
      ),
    );
  }
}
