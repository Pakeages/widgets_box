import 'package:widgets_box/src/foundation/theme/wb_theme.dart';
import 'package:widgets_box/src/foundation/theme/wb_list_row_theme.dart';
import 'package:material_ui/material_ui.dart';

/// A tappable content row — the `InkWell → Row(leading, title/subtitle,
/// trailing)` shape every app re-implements for settings, menus, pickers and
/// info rows. Use the named helpers for the common shapes.
///
/// ```dart
/// WBListRow.menu(leading: Icon(Icons.person), title: 'Profile', onTap: ...);
/// WBListRow.toggle(title: 'Notifications', value: on, onChanged: ...);
/// WBListRow.picker(label: 'Warehouse', value: name, onTap: ...);
/// ```
class WBListRow extends StatelessWidget {
  final double? selectedOpacity;
  final Color? selectedColor;
  final double? borderWidth;
  final Color? borderColor;
  final double? subtitleSpacing;
  final double? trailingSpacing;
  final double? leadingSpacing;
  final Widget? leading;
  final String title;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry? padding;

  /// Renders the title/subtitle in the theme's error color for destructive
  /// actions (e.g. "Delete account", "Log out").
  final bool destructive;

  final TextStyle? titleStyle;
  final TextStyle? subtitleStyle;

  /// Highlights the row as the selected/active one (tinted background + bold
  /// title).
  final bool selected;

  /// Draws the row inside its own bordered surface (some pickers/tiles are
  /// standalone cards rather than list items).
  final bool? bordered;

  /// Background fill for the row's own surface.
  final Color? backgroundColor;

  /// Corner radius when [bordered] or [backgroundColor] is used.
  final double? borderRadius;

  const WBListRow({
    this.selectedOpacity,
    this.selectedColor,
    this.borderWidth,
    this.borderColor,
    this.subtitleSpacing,
    this.trailingSpacing,
    this.leadingSpacing,
    super.key,
    this.leading,
    required this.title,
    this.subtitle,
    this.trailing,
    this.onTap,
    this.padding,
    this.destructive = false,
    this.titleStyle,
    this.subtitleStyle,
    this.selected = false,
    this.bordered,
    this.backgroundColor,
    this.borderRadius,
  });

  /// A navigation row with an auto, RTL-aware chevron as the trailing widget.
  factory WBListRow.menu({
    Key? key,
    Widget? leading,
    required String title,
    String? subtitle,
    VoidCallback? onTap,
    EdgeInsetsGeometry? padding,
    bool destructive = false,
    Widget? trailing,
  }) {
    return WBListRow(
      key: key,
      leading: leading,
      title: title,
      subtitle: subtitle,
      onTap: onTap,
      padding: padding,
      destructive: destructive,
      trailing: trailing ?? const _Chevron(),
    );
  }

  /// A row with a trailing switch.
  factory WBListRow.toggle({
    Key? key,
    Widget? leading,
    required String title,
    String? subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
    EdgeInsetsGeometry? padding,
  }) {
    return WBListRow(
      key: key,
      leading: leading,
      title: title,
      subtitle: subtitle,
      padding: padding,
      onTap: () => onChanged(!value),
      trailing: Switch(value: value, onChanged: onChanged),
    );
  }

  /// A picker row: [label] as the title with the current [value] + a drop
  /// chevron on the trailing side.
  factory WBListRow.picker({
    Key? key,
    Widget? leading,
    required String label,
    String? value,
    VoidCallback? onTap,
    EdgeInsetsGeometry? padding,
  }) {
    return WBListRow(
      key: key,
      leading: leading,
      title: label,
      onTap: onTap,
      padding: padding,
      trailing: _PickerValue(value: value),
    );
  }

  @override
  Widget build(BuildContext context) {
    final config = WBTheme.of(context).component<WBListRowTheme>();
    final selectedOpacity =
        this.selectedOpacity ?? config?.selectedOpacity ?? 0.08;
    final selectedColor = this.selectedColor ?? config?.selectedColor;
    final borderWidth = this.borderWidth ?? config?.borderWidth ?? 1;
    final borderColor = this.borderColor ?? config?.borderColor;
    final subtitleSpacing =
        this.subtitleSpacing ??
        config?.subtitleSpacing ??
        WBTheme.of(context).tokens.gapOverride ??
        2;
    final trailingSpacing =
        this.trailingSpacing ??
        config?.trailingSpacing ??
        WBTheme.of(context).tokens.gapOverride ??
        8;
    final leadingSpacing =
        this.leadingSpacing ??
        config?.leadingSpacing ??
        WBTheme.of(context).tokens.gapOverride ??
        12;
    final padding =
        this.padding ?? config?.padding ?? WBTheme.of(context).contentPadding;
    final titleStyle =
        config?.titleStyle?.merge(this.titleStyle) ?? this.titleStyle;
    final subtitleStyle =
        config?.subtitleStyle?.merge(this.subtitleStyle) ?? this.subtitleStyle;
    final bordered = this.bordered ?? config?.bordered ?? false;
    final backgroundColor = this.backgroundColor ?? config?.backgroundColor;
    final borderRadius = this.borderRadius ?? config?.borderRadius ?? 12;

    final theme = Theme.of(context);
    final titleColor = destructive
        ? theme.colorScheme.error
        : (selected ? (selectedColor ?? theme.colorScheme.primary) : null);

    final row = Padding(
      padding:
          padding ?? const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          if (leading != null) ...[leading!, SizedBox(width: leadingSpacing)],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  title,
                  style:
                      titleStyle ??
                      theme.textTheme.titleMedium?.copyWith(
                        color: titleColor,
                        fontWeight: selected ? FontWeight.bold : null,
                      ),
                ),
                if (subtitle != null) ...[
                  SizedBox(height: subtitleSpacing),
                  Text(
                    subtitle!,
                    style:
                        subtitleStyle ??
                        theme.textTheme.bodySmall?.copyWith(
                          color: theme.hintColor,
                        ),
                  ),
                ],
              ],
            ),
          ),
          if (trailing != null) ...[
            SizedBox(width: trailingSpacing),
            trailing!,
          ],
        ],
      ),
    );

    // Optional self-drawn surface (bordered card / selected highlight / fill).
    final bool hasSurface = bordered || selected || backgroundColor != null;
    final radius = BorderRadius.circular(borderRadius);

    Widget content = row;
    if (hasSurface) {
      content = DecoratedBox(
        decoration: BoxDecoration(
          color:
              backgroundColor ??
              (selected
                  ? theme.colorScheme.primary.withValues(alpha: selectedOpacity)
                  : null),
          borderRadius: radius,
          border: bordered || selected
              ? Border.all(
                  width: borderWidth,
                  color:
                      borderColor ??
                      (selected
                          ? (selectedColor ?? theme.colorScheme.primary)
                          : theme.dividerColor),
                )
              : null,
        ),
        child: row,
      );
    }

    if (onTap == null) return content;
    return Material(
      type: MaterialType.transparency,
      child: InkWell(
        onTap: onTap,
        borderRadius: hasSurface ? radius : null,
        child: content,
      ),
    );
  }
}

/// A directional chevron that points toward the reading edge (right in LTR,
/// left in RTL).
class _Chevron extends StatelessWidget {
  const _Chevron();

  @override
  Widget build(BuildContext context) {
    return Icon(
      Directionality.of(context) == TextDirection.rtl
          ? Icons.chevron_left
          : Icons.chevron_right,
      color: Theme.of(context).hintColor,
    );
  }
}

class _PickerValue extends StatelessWidget {
  final String? value;
  const _PickerValue({this.value});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (value != null)
          Flexible(
            child: Text(
              value!,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.hintColor,
              ),
            ),
          ),
        Icon(Icons.keyboard_arrow_down, color: theme.hintColor),
      ],
    );
  }
}
