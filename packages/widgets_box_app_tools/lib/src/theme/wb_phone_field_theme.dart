import 'package:material_ui/material_ui.dart';
import 'package:widgets_box/widgets_box.dart';

/// Sparse presentation defaults. Null fields inherit from the enclosing scope.
@immutable
class WBPhoneFieldTheme extends WBComponentTheme<WBPhoneFieldTheme> {
  const WBPhoneFieldTheme({this.decoration, this.maxWidth});
  final InputDecoration? decoration;
  final double? maxWidth;

  @override
  WBPhoneFieldTheme merge(WBPhoneFieldTheme? other) => other == null
      ? this
      : WBPhoneFieldTheme(
          decoration: decoration == null
              ? other.decoration
              : WBInputTheme.mergeDecoration(other.decoration, decoration!),
          maxWidth: other.maxWidth ?? maxWidth,
        );

  @override
  List<Object?> get values => [decoration, maxWidth];
}
