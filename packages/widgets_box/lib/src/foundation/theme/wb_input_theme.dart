import 'wb_component_theme.dart';

import 'package:material_ui/material_ui.dart';

/// Appearance and specialized input defaults for the text-field family, resolved through
/// [WBTheme]. Null fields fall back to [WBThemeData] and
/// then to the widget's built-in default.
@immutable
class WBInputTheme extends WBComponentTheme<WBInputTheme> {
  /// Arabic-letter policy for email, phone, password and confirmation only.
  /// Null inherits; the final fallback blocks Arabic letters. Ordinary text
  /// fields remain unrestricted. Direct field properties override this value.
  final bool? allowArabicLetters;
  final double? width;
  final double? height;
  final double? radius;
  final EdgeInsetsGeometry? contentPadding;
  final double? cursorHeight;
  final Color? iconColor;
  final double? iconPadding;
  final double? iconSize;

  /// Fill color applied when a field is `filled`.
  final Color? fillColor;

  /// Border color for the enabled (unfocused) state.
  final Color? borderColor;

  /// Border color for the focused state. Falls back to the theme primary.
  final Color? focusedBorderColor;

  /// Border stroke width. Defaults to 1.0 when a border color is set.
  final double? borderWidth;

  /// Color for the floating/label text. Falls back to the theme.
  final Color? labelColor;

  final InputDecoration? decoration;
  final TextStyle? style;
  final Color? cursorColor;
  final Color? errorBorderColor;
  final Color? disabledBorderColor;
  final bool? filled;

  final double? cursorWidth;
  final Radius? cursorRadius;
  final bool? showCursor;
  final Brightness? keyboardAppearance;

  const WBInputTheme({
    this.allowArabicLetters,
    this.width,
    this.height,
    this.radius,
    this.contentPadding,
    this.cursorHeight,
    this.iconColor,
    this.iconPadding,
    this.iconSize,
    this.fillColor,
    this.borderColor,
    this.focusedBorderColor,
    this.borderWidth,
    this.labelColor,
    this.decoration,
    this.cursorWidth,
    this.cursorRadius,
    this.showCursor,
    this.keyboardAppearance,

    this.style,
    this.cursorColor,
    this.errorBorderColor,
    this.disabledBorderColor,
    this.filled,
  });

  @override
  WBInputTheme merge(WBInputTheme? other) => other == null
      ? this
      : WBInputTheme(
          allowArabicLetters: other.allowArabicLetters ?? allowArabicLetters,
          width: other.width ?? width,
          cursorWidth: other.cursorWidth ?? cursorWidth,
          cursorRadius: other.cursorRadius ?? cursorRadius,
          showCursor: other.showCursor ?? showCursor,
          keyboardAppearance: other.keyboardAppearance ?? keyboardAppearance,

          height: other.height ?? height,
          radius: other.radius ?? radius,
          contentPadding: other.contentPadding ?? contentPadding,
          cursorHeight: other.cursorHeight ?? cursorHeight,
          iconColor: other.iconColor ?? iconColor,
          iconPadding: other.iconPadding ?? iconPadding,
          iconSize: other.iconSize ?? iconSize,
          fillColor: other.fillColor ?? fillColor,
          borderColor: other.borderColor ?? borderColor,
          focusedBorderColor: other.focusedBorderColor ?? focusedBorderColor,
          borderWidth: other.borderWidth ?? borderWidth,
          labelColor: other.labelColor ?? labelColor,
          decoration: other.decoration == null
              ? decoration
              : mergeDecoration(
                  other.decoration,
                  decoration ?? const InputDecoration(),
                ),
          style: style?.merge(other.style) ?? other.style,
          cursorColor: other.cursorColor ?? cursorColor,
          errorBorderColor: other.errorBorderColor ?? errorBorderColor,
          disabledBorderColor: other.disabledBorderColor ?? disabledBorderColor,
          filled: other.filled ?? filled,
        );

  @override
  WBInputTheme copyWith({
    bool? allowArabicLetters,
    double? width,
    double? height,
    double? radius,
    EdgeInsetsGeometry? contentPadding,
    double? cursorHeight,
    Color? iconColor,
    double? iconPadding,
    double? iconSize,
    Color? fillColor,
    Color? borderColor,
    Color? focusedBorderColor,
    double? borderWidth,
    Color? labelColor,
    InputDecoration? decoration,
    double? cursorWidth,
    Radius? cursorRadius,
    bool? showCursor,
    Brightness? keyboardAppearance,

    TextStyle? style,
    Color? cursorColor,
    Color? errorBorderColor,
    Color? disabledBorderColor,
    bool? filled,
  }) => merge(
    WBInputTheme(
      allowArabicLetters: allowArabicLetters,
      width: width,
      height: height,
      radius: radius,
      contentPadding: contentPadding,
      cursorHeight: cursorHeight,
      iconColor: iconColor,
      iconPadding: iconPadding,
      iconSize: iconSize,
      fillColor: fillColor,
      borderColor: borderColor,
      focusedBorderColor: focusedBorderColor,
      borderWidth: borderWidth,
      labelColor: labelColor,
      decoration: decoration,
      cursorWidth: cursorWidth,
      cursorRadius: cursorRadius,
      showCursor: showCursor,
      keyboardAppearance: keyboardAppearance,

      style: style,
      cursorColor: cursorColor,
      errorBorderColor: errorBorderColor,
      disabledBorderColor: disabledBorderColor,
      filled: filled,
    ),
  );

  @override
  List<Object?> get values => [
    allowArabicLetters,
    cursorWidth,
    cursorRadius,
    showCursor,
    keyboardAppearance,

    width,
    height,
    radius,
    contentPadding,
    cursorHeight,
    iconColor,
    iconPadding,
    iconSize,
    fillColor,
    borderColor,
    focusedBorderColor,
    borderWidth,
    labelColor,
    decoration,
    style,
    cursorColor,
    errorBorderColor,
    disabledBorderColor,
    filled,
  ];

  /// A supplied decoration overrides only its non-null fields. Mutually
  /// exclusive label/prefix/suffix representations are kept mutually exclusive.
  static InputDecoration mergeDecoration(
    InputDecoration? local,
    InputDecoration parent,
  ) {
    if (local == null) return parent;
    return _style(_content(local, parent), parent);
  }

  static InputDecoration _style(
    InputDecoration local,
    InputDecoration parent,
  ) => local.copyWith(
    iconColor: local.iconColor ?? parent.iconColor,
    labelStyle: parent.labelStyle?.merge(local.labelStyle) ?? local.labelStyle,
    floatingLabelStyle:
        parent.floatingLabelStyle?.merge(local.floatingLabelStyle) ??
        local.floatingLabelStyle,
    helperStyle:
        parent.helperStyle?.merge(local.helperStyle) ?? local.helperStyle,
    helperMaxLines: local.helperMaxLines ?? parent.helperMaxLines,
    hintStyle: parent.hintStyle?.merge(local.hintStyle) ?? local.hintStyle,
    hintTextDirection: local.hintTextDirection ?? parent.hintTextDirection,
    labelTextDirection: local.labelTextDirection ?? parent.labelTextDirection,
    hintFadeDuration: local.hintFadeDuration ?? parent.hintFadeDuration,
    hintMaxLines: local.hintMaxLines ?? parent.hintMaxLines,
    errorStyle: parent.errorStyle?.merge(local.errorStyle) ?? local.errorStyle,
    errorMaxLines: local.errorMaxLines ?? parent.errorMaxLines,
    floatingLabelBehavior:
        local.floatingLabelBehavior ?? parent.floatingLabelBehavior,
    floatingLabelAlignment:
        local.floatingLabelAlignment ?? parent.floatingLabelAlignment,
    isDense: local.isDense ?? parent.isDense,
    contentPadding: local.contentPadding ?? parent.contentPadding,
    prefixIconConstraints:
        local.prefixIconConstraints ?? parent.prefixIconConstraints,
    prefixStyle:
        parent.prefixStyle?.merge(local.prefixStyle) ?? local.prefixStyle,
    prefixIconColor: local.prefixIconColor ?? parent.prefixIconColor,
    suffixStyle:
        parent.suffixStyle?.merge(local.suffixStyle) ?? local.suffixStyle,
    suffixIconColor: local.suffixIconColor ?? parent.suffixIconColor,
    suffixIconConstraints:
        local.suffixIconConstraints ?? parent.suffixIconConstraints,
    counterStyle:
        parent.counterStyle?.merge(local.counterStyle) ?? local.counterStyle,
    filled: local.filled ?? parent.filled,
    fillColor: local.fillColor ?? parent.fillColor,
    focusColor: local.focusColor ?? parent.focusColor,
    hoverColor: local.hoverColor ?? parent.hoverColor,
    errorBorder: local.errorBorder ?? parent.errorBorder,
    focusedBorder: local.focusedBorder ?? parent.focusedBorder,
    focusedErrorBorder: local.focusedErrorBorder ?? parent.focusedErrorBorder,
    disabledBorder: local.disabledBorder ?? parent.disabledBorder,
    enabledBorder: local.enabledBorder ?? parent.enabledBorder,
    border: local.border ?? parent.border,
    alignLabelWithHint: local.alignLabelWithHint ?? parent.alignLabelWithHint,
    constraints: local.constraints ?? parent.constraints,
    visualDensity: local.visualDensity ?? parent.visualDensity,
    supportingTextPadding:
        local.supportingTextPadding ?? parent.supportingTextPadding,
  );
  static InputDecoration _content(
    InputDecoration local,
    InputDecoration parent,
  ) => local.copyWith(
    icon: local.icon ?? parent.icon,
    helper: local.helperText != null
        ? null
        : local.helper ?? (parent.helperText == null ? parent.helper : null),
    helperText: local.helper != null
        ? null
        : local.helperText ??
              (parent.helper == null ? parent.helperText : null),
    hint: local.hintText != null
        ? null
        : local.hint ?? (parent.hintText == null ? parent.hint : null),
    hintText: local.hint != null
        ? null
        : local.hintText ?? (parent.hint == null ? parent.hintText : null),
    error: local.errorText != null
        ? null
        : local.error ?? (parent.errorText == null ? parent.error : null),
    errorText: local.error != null
        ? null
        : local.errorText ?? (parent.error == null ? parent.errorText : null),
    prefixIcon: local.prefixIcon ?? parent.prefixIcon,
    suffixIcon: local.suffixIcon ?? parent.suffixIcon,
    counter: local.counter ?? parent.counter,
    counterText: local.counterText ?? parent.counterText,
    semanticCounterText:
        local.semanticCounterText ?? parent.semanticCounterText,
    isCollapsed: local.isCollapsed ?? parent.isCollapsed,
    label: local.labelText != null
        ? null
        : local.label ?? (parent.labelText == null ? parent.label : null),
    labelText: local.label != null
        ? null
        : local.labelText ?? (parent.label == null ? parent.labelText : null),
    prefix: local.prefixText != null
        ? null
        : local.prefix ?? (parent.prefixText == null ? parent.prefix : null),
    prefixText: local.prefix != null
        ? null
        : local.prefixText ??
              (parent.prefix == null ? parent.prefixText : null),
    suffix: local.suffixText != null
        ? null
        : local.suffix ?? (parent.suffixText == null ? parent.suffix : null),
    suffixText: local.suffix != null
        ? null
        : local.suffixText ??
              (parent.suffix == null ? parent.suffixText : null),
    maintainHintSize: local.maintainHintSize,
    maintainLabelSize: local.maintainLabelSize,
  );
}
