import 'wb_component_theme.dart';

class WBGapTheme extends WBComponentTheme<WBGapTheme> {
  final double? xs;
  final double? sm;
  final double? md;
  final double? lg;
  final double? xl;
  const WBGapTheme({this.xs, this.sm, this.md, this.lg, this.xl});
  @override
  WBGapTheme merge(WBGapTheme? other) => other == null
      ? this
      : WBGapTheme(
          xs: other.xs ?? xs,
          sm: other.sm ?? sm,
          md: other.md ?? md,
          lg: other.lg ?? lg,
          xl: other.xl ?? xl,
        );
  @override
  WBGapTheme copyWith({
    double? xs,
    double? sm,
    double? md,
    double? lg,
    double? xl,
  }) => merge(WBGapTheme(xs: xs, sm: sm, md: md, lg: lg, xl: xl));
  @override
  List<Object?> get values => [xs, sm, md, lg, xl];
}
