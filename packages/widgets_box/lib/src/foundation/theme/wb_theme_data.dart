// Sparse public constructor parameters intentionally use private backing fields.
// ignore_for_file: prefer_initializing_formals
import 'wb_component_theme.dart';
import 'wb_tokens.dart';

import 'package:material_ui/material_ui.dart';

import 'package:widgets_box/src/foundation/theme/wb_button_theme.dart';
import 'package:widgets_box/src/foundation/theme/wb_card_theme.dart';
import 'package:widgets_box/src/foundation/theme/wb_input_theme.dart';
import 'package:widgets_box/src/foundation/theme/wb_toast_theme.dart';

/// Root configuration for `widgets_box`, provided via
/// [WBTheme]. Widgets resolve each value as
/// `instance > component/family > package fields/tokens > Flutter theme/defaults`
/// so there is a single, drift-proof source of truth for the built-in numbers.
@immutable
class WBThemeData extends ThemeExtension<WBThemeData> {
  final WBTokens? _tokens;
  WBTokens get tokens => _tokens ?? const WBTokens();
  final List<WBComponentConfiguration> components;
  final double? width;
  final double? height;
  final double? radius;
  final EdgeInsetsGeometry? contentPadding;
  final WBInputTheme? inputs;
  final WBButtonTheme? buttons;
  final WBToastTheme? toasts;
  final WBCardTheme? cards;

  const WBThemeData({
    WBTokens? tokens,
    this.components = const [],
    this.width,
    this.height,
    this.radius,
    this.contentPadding,
    this.inputs,
    this.buttons,
    this.toasts,
    this.cards,
  }) : _tokens = tokens;

  /// Empty configuration defers to Flutter themes and component fallbacks.
  /// Global dimensions only override components when explicitly supplied.
  static const WBThemeData defaults = WBThemeData();

  /// A focused component configuration. Optional integrations register their
  /// own typed configurations here without adding a core dependency.
  T? component<T extends WBComponentTheme<T>>() {
    T? result;
    for (final config in components) {
      if (config is T) result = result == null ? config : result.merge(config);
    }
    return result;
  }

  WBThemeData merge(WBThemeData? other) {
    if (other == null) return this;
    final registry = <Type, WBComponentConfiguration>{};
    for (final WBComponentConfiguration config in <WBComponentConfiguration>[
      ...components,
      ...other.components,
    ]) {
      final previous = registry[config.runtimeType];
      if (previous == null) {
        registry[config.runtimeType] = config;
      } else {
        registry[config.runtimeType] = previous.mergeConfiguration(config);
      }
    }
    return WBThemeData(
      tokens: tokens.merge(other._tokens),
      width: other.width ?? width,
      height: other.height ?? height,
      radius: other.radius ?? radius,
      contentPadding: other.contentPadding ?? contentPadding,
      inputs: inputs?.merge(other.inputs) ?? other.inputs,
      buttons: buttons?.merge(other.buttons) ?? other.buttons,
      cards: cards?.merge(other.cards) ?? other.cards,
      toasts: toasts?.merge(other.toasts) ?? other.toasts,
      components: List.unmodifiable(registry.values),
    );
  }

  bool _sameComponents(WBThemeData other) {
    if (components.length != other.components.length) return false;
    for (var i = 0; i < components.length; i++) {
      if (components[i] != other.components[i]) return false;
    }
    return true;
  }

  @override
  WBThemeData copyWith({
    double? width,
    double? height,
    double? radius,
    EdgeInsetsGeometry? contentPadding,
    WBInputTheme? inputs,
    WBButtonTheme? buttons,
    WBToastTheme? toasts,
    WBCardTheme? cards,
    WBTokens? tokens,
    List<WBComponentConfiguration>? components,
  }) => WBThemeData(
    tokens: tokens ?? _tokens,
    components: components ?? this.components,
    width: width ?? this.width,
    height: height ?? this.height,
    radius: radius ?? this.radius,
    contentPadding: contentPadding ?? this.contentPadding,
    inputs: inputs ?? this.inputs,
    buttons: buttons ?? this.buttons,
    toasts: toasts ?? this.toasts,
    cards: cards ?? this.cards,
  );

  @override
  WBThemeData lerp(covariant WBThemeData? other, double t) {
    if (other == null) return this;
    double? value(double? a, double? b) =>
        a == null || b == null ? (t < 0.5 ? a : b) : a + (b - a) * t;
    return WBThemeData(
      width: value(width, other.width),
      height: value(height, other.height),
      radius: value(radius, other.radius),
      contentPadding: EdgeInsetsGeometry.lerp(
        contentPadding,
        other.contentPadding,
        t,
      ),
      inputs: t < .5 ? inputs : other.inputs,
      buttons: t < .5 ? buttons : other.buttons,
      toasts: t < .5 ? toasts : other.toasts,
      cards: t < .5 ? cards : other.cards,
      tokens: t < .5 ? _tokens : other._tokens,
      components: t < .5 ? components : other.components,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is WBThemeData &&
          runtimeType == other.runtimeType &&
          _tokens == other._tokens &&
          _sameComponents(other) &&
          width == other.width &&
          height == other.height &&
          radius == other.radius &&
          contentPadding == other.contentPadding &&
          inputs == other.inputs &&
          buttons == other.buttons &&
          toasts == other.toasts &&
          cards == other.cards;

  @override
  int get hashCode => Object.hash(
    _tokens,
    Object.hashAll(components),
    width,
    height,
    radius,
    contentPadding,
    inputs,
    buttons,
    toasts,
    cards,
  );
}
