import 'package:material_ui/material_ui.dart';
import 'package:widgets_box/widgets_box.dart';

/// Sparse presentation defaults. Null fields inherit from the enclosing scope.
@immutable
class WBLottieProgressTheme extends WBComponentTheme<WBLottieProgressTheme> {
  const WBLottieProgressTheme({
    this.width,
    this.height,
    this.fit,
    this.alignment,
    this.animate,
    this.repeat,
    this.fallback,
  });
  final double? width;
  final double? height;
  final BoxFit? fit;
  final AlignmentGeometry? alignment;
  final bool? animate;
  final bool? repeat;
  final Widget? fallback;

  @override
  WBLottieProgressTheme merge(WBLottieProgressTheme? other) => other == null
      ? this
      : WBLottieProgressTheme(
          width: other.width ?? width,
          height: other.height ?? height,
          fit: other.fit ?? fit,
          alignment: other.alignment ?? alignment,
          animate: other.animate ?? animate,
          repeat: other.repeat ?? repeat,
          fallback: other.fallback ?? fallback,
        );

  @override
  List<Object?> get values => [
    width,
    height,
    fit,
    alignment,
    animate,
    repeat,
    fallback,
  ];
}
