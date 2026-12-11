// Private nullable backing fields preserve omission versus explicit defaults.
// ignore_for_file: prefer_initializing_formals
import 'package:material_ui/material_ui.dart';

@immutable
class WBTokens {
  final double? _controlMinHeight;
  double? get controlMinHeightOverride => _controlMinHeight;
  double get controlMinHeight => _controlMinHeight ?? 44;
  final double? _radius;
  double? get radiusOverride => _radius;
  double get radius => _radius ?? 8;
  final double? _gap;
  double? get gapOverride => _gap;
  double get gap => _gap ?? 8;
  final EdgeInsetsGeometry? _controlPadding;
  EdgeInsetsGeometry? get controlPaddingOverride => _controlPadding;
  EdgeInsetsGeometry get controlPadding =>
      _controlPadding ??
      const EdgeInsets.symmetric(horizontal: 12, vertical: 10);
  final EdgeInsetsGeometry? _cardPadding;
  EdgeInsetsGeometry? get cardPaddingOverride => _cardPadding;
  EdgeInsetsGeometry get cardPadding =>
      _cardPadding ?? const EdgeInsets.all(16);
  const WBTokens({
    double? controlMinHeight,
    double? radius,
    double? gap,
    EdgeInsetsGeometry? controlPadding,
    EdgeInsetsGeometry? cardPadding,
  }) : _controlMinHeight = controlMinHeight,
       _radius = radius,
       _gap = gap,
       _controlPadding = controlPadding,
       _cardPadding = cardPadding;
  WBTokens copyWith({
    double? controlMinHeight,
    double? radius,
    double? gap,
    EdgeInsetsGeometry? controlPadding,
    EdgeInsetsGeometry? cardPadding,
  }) => merge(
    WBTokens(
      controlMinHeight: controlMinHeight,
      radius: radius,
      gap: gap,
      controlPadding: controlPadding,
      cardPadding: cardPadding,
    ),
  );

  WBTokens merge(WBTokens? other) => other == null
      ? this
      : WBTokens(
          controlMinHeight: other._controlMinHeight ?? _controlMinHeight,
          radius: other._radius ?? _radius,
          gap: other._gap ?? _gap,
          controlPadding: other._controlPadding ?? _controlPadding,
          cardPadding: other._cardPadding ?? _cardPadding,
        );
  @override
  bool operator ==(Object other) =>
      other is WBTokens &&
      _controlMinHeight == other._controlMinHeight &&
      _radius == other._radius &&
      _gap == other._gap &&
      _controlPadding == other._controlPadding &&
      _cardPadding == other._cardPadding;
  @override
  int get hashCode => Object.hash(
    _controlMinHeight,
    _radius,
    _gap,
    _controlPadding,
    _cardPadding,
  );
}
