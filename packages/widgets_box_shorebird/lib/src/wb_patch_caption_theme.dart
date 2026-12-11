import 'package:material_ui/material_ui.dart';
import 'package:widgets_box/widgets_box.dart';

/// Sparse presentation defaults. Null fields inherit from the enclosing scope.
@immutable
class WBPatchCaptionTheme extends WBComponentTheme<WBPatchCaptionTheme> {
  const WBPatchCaptionTheme({
    this.style,
    this.textAlign,
    this.overflow,
    this.maxLines,
    this.fallback,
  });
  final TextStyle? style;
  final TextAlign? textAlign;
  final TextOverflow? overflow;
  final int? maxLines;
  final Widget? fallback;

  @override
  WBPatchCaptionTheme merge(WBPatchCaptionTheme? other) => other == null
      ? this
      : WBPatchCaptionTheme(
          style: style?.merge(other.style) ?? other.style,
          textAlign: other.textAlign ?? textAlign,
          overflow: other.overflow ?? overflow,
          maxLines: other.maxLines ?? maxLines,
          fallback: other.fallback ?? fallback,
        );

  @override
  List<Object?> get values => [style, textAlign, overflow, maxLines, fallback];
}
