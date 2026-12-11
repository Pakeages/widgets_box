import 'package:material_ui/material_ui.dart';
import 'package:widgets_box/widgets_box.dart';

/// Sparse presentation defaults. Null fields inherit from the enclosing scope.
@immutable
class WBAppVersionTheme extends WBComponentTheme<WBAppVersionTheme> {
  const WBAppVersionTheme({
    this.style,
    this.loading,
    this.errorFallback,
    this.textAlign,
    this.overflow,
    this.maxLines,
  });
  final TextStyle? style;
  final Widget? loading;
  final Widget? errorFallback;
  final TextAlign? textAlign;
  final TextOverflow? overflow;
  final int? maxLines;

  @override
  WBAppVersionTheme merge(WBAppVersionTheme? other) => other == null
      ? this
      : WBAppVersionTheme(
          style: style?.merge(other.style) ?? other.style,
          loading: other.loading ?? loading,
          errorFallback: other.errorFallback ?? errorFallback,
          textAlign: other.textAlign ?? textAlign,
          overflow: other.overflow ?? overflow,
          maxLines: other.maxLines ?? maxLines,
        );

  @override
  List<Object?> get values => [
    style,
    loading,
    errorFallback,
    textAlign,
    overflow,
    maxLines,
  ];
}
