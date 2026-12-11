import 'package:material_ui/material_ui.dart';
import 'package:widgets_box/src/foundation/theme/wb_theme.dart';

/// Shared styling boundary for text, dropdown, phone and date controls.
abstract final class WBInputDecoration {
  static InputDecoration resolve(
    BuildContext context, {
    InputDecoration? decoration,
    WBInputTheme? config,
    String? hintText,
    String? labelText,
    TextDirection? hintTextDirection,
    Widget? prefixIcon,
    Widget? suffixIcon,
    double? radius,
    double? fallbackRadius,
    bool? enabled,
    bool? filled,
  }) {
    final data = WBTheme.of(context);
    final family = (data.inputs ?? const WBInputTheme()).merge(config);
    final theme = Theme.of(context);
    final corner =
        radius ??
        family.radius ??
        data.radius ??
        data.tokens.radiusOverride ??
        (theme.inputDecorationTheme.border == null ? fallbackRadius : null);
    InputBorder? border(Color? color, [Color? fallback]) {
      if (corner == null && color == null && family.borderWidth == null) {
        return null;
      }
      return OutlineInputBorder(
        borderRadius: BorderRadius.circular(corner ?? data.tokens.radius),
        borderSide: BorderSide(
          color: color ?? fallback ?? theme.colorScheme.outline,
          width: family.borderWidth ?? 1,
        ),
      );
    }

    Widget? icon(Widget? child) => child == null
        ? null
        : Padding(
            padding: EdgeInsets.all(family.iconPadding ?? 0),
            child: IconTheme.merge(
              data: IconThemeData(
                color: family.iconColor,
                size: family.iconSize,
              ),
              child: child,
            ),
          );
    final defaults = InputDecoration(
      contentPadding:
          family.contentPadding ??
          data.contentPadding ??
          data.tokens.controlPaddingOverride,
      constraints:
          (family.height ??
                  data.height ??
                  data.tokens.controlMinHeightOverride) ==
              null
          ? null
          : BoxConstraints(
              minHeight:
                  (family.height ??
                  data.height ??
                  data.tokens.controlMinHeightOverride)!,
            ),
      fillColor: family.fillColor,
      filled: family.filled ?? (family.fillColor == null ? null : true),
      labelStyle: family.labelColor == null
          ? null
          : TextStyle(color: family.labelColor),
      border: border(family.borderColor),
      enabledBorder: border(family.borderColor),
      focusedBorder: border(
        family.focusedBorderColor,
        theme.colorScheme.primary,
      ),
      errorBorder: border(family.errorBorderColor, theme.colorScheme.error),
      focusedErrorBorder: border(
        family.errorBorderColor,
        theme.colorScheme.error,
      ),
      disabledBorder: border(family.disabledBorderColor),
    );
    final inherited = merge(family.decoration, defaults);
    final content = merge(
      InputDecoration(
        maintainHintSize: inherited.maintainHintSize,
        maintainLabelSize: inherited.maintainLabelSize,
        hintText: hintText,
        labelText: labelText,
        hintTextDirection: hintTextDirection,
        prefixIcon: icon(prefixIcon),
        suffixIcon: icon(suffixIcon),
        filled: filled,
      ),
      inherited,
    );
    var result = merge(decoration, content);
    if (radius != null) {
      InputBorder rounded(InputBorder? value) => OutlineInputBorder(
        borderRadius: BorderRadius.circular(radius),
        borderSide:
            value?.borderSide ?? BorderSide(color: theme.colorScheme.outline),
      );
      result = result.copyWith(
        border: rounded(result.border),
        enabledBorder: rounded(result.enabledBorder),
        focusedBorder: rounded(result.focusedBorder),
        errorBorder: rounded(result.errorBorder),
        focusedErrorBorder: rounded(result.focusedErrorBorder),
        disabledBorder: rounded(result.disabledBorder),
      );
    }
    return result
        .copyWith(enabled: enabled)
        .applyDefaults(theme.inputDecorationTheme);
  }

  static InputDecoration merge(
    InputDecoration? local,
    InputDecoration parent,
  ) => WBInputTheme.mergeDecoration(local, parent);
}
