import 'package:widgets_box/src/foundation/theme/wb_error_state_theme.dart';
import 'package:widgets_box/src/foundation/theme/wb_theme.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgets_box/src/foundation/localization/wb_localizations.dart';

import 'wb_empty_state.dart';

class WBErrorState extends StatelessWidget {
  final double? spacing;
  final EdgeInsetsGeometry? padding;
  final TextStyle? titleStyle;
  final double? iconSize;
  final Color? iconColor;
  final IconData? icon;
  final String? message;
  final VoidCallback? onRetry;
  const WBErrorState({
    this.spacing,
    this.padding,
    this.titleStyle,
    this.iconSize,
    this.iconColor,
    this.icon,
    super.key,
    this.message,
    this.onRetry,
  });
  @override
  Widget build(BuildContext context) {
    final config = WBTheme.of(context).component<WBErrorStateTheme>();
    final icon = this.icon ?? config?.icon ?? Icons.error_outline;
    final iconColor =
        this.iconColor ??
        config?.iconColor ??
        Theme.of(context).colorScheme.error;
    final iconSize = this.iconSize ?? config?.iconSize;
    final titleStyle =
        config?.titleStyle?.merge(this.titleStyle) ?? this.titleStyle;
    final padding =
        this.padding ?? config?.padding ?? WBTheme.of(context).contentPadding;
    final spacing = this.spacing ?? config?.spacing;
    return WBEmptyState(
      title: message ?? WBLocalizations.of(context).errorTitle,
      illustration: Icon(icon, size: iconSize, color: iconColor),
      onRetry: onRetry,
      titleStyle: titleStyle,
      padding: padding,
      spacing: spacing,
    );
  }
}
