import 'package:widgets_box/src/foundation/theme/wb_button_style_merge.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgets_box/src/foundation/theme/wb_theme.dart';

import '../wb_button.dart';

abstract final class WBButtonStyles {
  static WBButtonTheme family(BuildContext context, WBButton widget) =>
      (WBTheme.of(context).buttons ?? const WBButtonTheme()).merge(
        widget.config,
      );

  static ButtonStyle resolve(BuildContext context, WBButton widget) {
    final data = WBTheme.of(context);
    final family = data.buttons;
    final scheme = Theme.of(context).colorScheme;
    final bg = switch (widget.variant) {
      WBButtonVariant.primary => scheme.primary,
      WBButtonVariant.secondary => scheme.secondaryContainer,
      WBButtonVariant.tertiary => Colors.transparent,
      WBButtonVariant.destructive => scheme.error,
    };
    final fg = switch (widget.variant) {
      WBButtonVariant.primary => scheme.onPrimary,
      WBButtonVariant.secondary => scheme.onSecondaryContainer,
      WBButtonVariant.tertiary => scheme.primary,
      WBButtonVariant.destructive => scheme.onError,
    };
    final defaults =
        dimensions(
          height: data.tokens.controlMinHeight,
          radius: data.tokens.radius,
          padding: data.tokens.controlPadding,
        ).inherit(
          ButtonStyle(
            elevation: const WidgetStatePropertyAll(0),
            backgroundColor: WidgetStateProperty.resolveWith(
              (s) => s.contains(WidgetState.disabled)
                  ? scheme.onSurface.withValues(alpha: .12)
                  : bg,
            ),
            foregroundColor: WidgetStateProperty.resolveWith(
              (s) => s.contains(WidgetState.disabled)
                  ? scheme.onSurface.withValues(alpha: .38)
                  : fg,
            ),
          ),
        );
    final package = dimensions(
      height: data.height ?? data.tokens.controlMinHeightOverride,
      radius: data.radius ?? data.tokens.radiusOverride,
      padding: data.contentPadding ?? data.tokens.controlPaddingOverride,
    );
    return defaults
        .inherit(Theme.of(context).elevatedButtonTheme.style)
        .inherit(package)
        .inherit(familyStyle(family, widget.variant))
        .inherit(familyStyle(widget.config, widget.variant))
        .inherit(widget.style)
        .inherit(
          dimensions(
            height: widget.height,
            radius: widget.radius,
            padding: widget.padding,
          ),
        )
        .inherit(
          colors(
            background: widget.backgroundColor,
            foreground: widget.foregroundColor,
            disabledBackground: widget.disabledBackgroundColor,
            disabledForeground: widget.disabledForegroundColor,
            border: widget.borderColor,
          ),
        )
        .inherit(ButtonStyle(textStyle: value(widget.labelStyle)));
  }

  static ButtonStyle familyStyle(
    WBButtonTheme? family,
    WBButtonVariant variant,
  ) {
    if (family == null) return const ButtonStyle();
    final variantStyle = switch (variant) {
      WBButtonVariant.primary => family.primaryStyle,
      WBButtonVariant.secondary => family.secondaryStyle,
      WBButtonVariant.tertiary => family.tertiaryStyle,
      WBButtonVariant.destructive => family.destructiveStyle,
    };
    return dimensions(
          height: family.height,
          radius: family.radius,
          padding: family.contentPadding,
        )
        .inherit(
          colors(
            background: family.backgroundColor,
            foreground: family.foregroundColor,
            disabledBackground: family.disabledBackgroundColor,
            disabledForeground: family.disableLabelColor,
            border: family.borderColor,
          ),
        )
        .inherit(
          ButtonStyle(
            elevation: value(family.elevation),
            textStyle: value(family.labelStyle),
          ),
        )
        .inherit(family.style)
        .inherit(variantStyle);
  }

  static WidgetStatePropertyAll<T>? value<T>(T? value) =>
      value == null ? null : WidgetStatePropertyAll(value);
  static ButtonStyle dimensions({
    double? height,
    double? radius,
    EdgeInsetsGeometry? padding,
  }) => ButtonStyle(
    minimumSize: height == null
        ? null
        : WidgetStatePropertyAll(Size(0, height)),
    shape: radius == null
        ? null
        : WidgetStatePropertyAll(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(radius)),
          ),
    padding: value(padding),
  );
  static ButtonStyle colors({
    Color? background,
    Color? foreground,
    Color? disabledBackground,
    Color? disabledForeground,
    Color? border,
  }) => ButtonStyle(
    // merge resolvers below only replace the specified states, preserving
    // sibling states from lower layers through the state-wise style cascade.
    backgroundColor: background == null && disabledBackground == null
        ? null
        : _PartialColor(background, disabledBackground),
    foregroundColor: foreground == null && disabledForeground == null
        ? null
        : _PartialColor(foreground, disabledForeground),
    side: border == null
        ? null
        : WidgetStatePropertyAll(BorderSide(color: border)),
  );
}

class _PartialColor implements WidgetStateProperty<Color?> {
  final Color? enabled, disabled;
  const _PartialColor(this.enabled, this.disabled);
  @override
  Color? resolve(Set<WidgetState> states) =>
      states.contains(WidgetState.disabled) ? disabled : enabled;
}
