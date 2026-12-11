import 'package:widgets_box/src/foundation/theme/wb_theme.dart';
import 'package:widgets_box/src/foundation/theme/wb_gap_theme.dart';
import 'package:material_ui/material_ui.dart';

/// A named-size spacer — the `VerticalSpacer`/`HorizontalSpacer` + `AppSpacer`
/// constants combo every app re-implements. Use the axis constructors with an
/// explicit size, or the t-shirt presets (vertical, the common case in
/// `Column`s).
///
/// ```dart
/// Column(children: [A(), const WBGap.md(), B()]);
/// Row(children: [X(), WBGap.horizontal(12), Y()]);
/// ```
class WBGap extends StatelessWidget {
  final double size;
  final _WBGapPreset? _preset;
  final Axis axis;

  const WBGap.vertical(this.size, {super.key})
    : axis = Axis.vertical,
      _preset = null;
  const WBGap.horizontal(this.size, {super.key})
    : axis = Axis.horizontal,
      _preset = null;

  const WBGap.xs({super.key})
    : size = 4,
      axis = Axis.vertical,
      _preset = _WBGapPreset.xs;
  const WBGap.sm({super.key})
    : size = 8,
      axis = Axis.vertical,
      _preset = _WBGapPreset.sm;
  const WBGap.md({super.key})
    : size = 12,
      axis = Axis.vertical,
      _preset = _WBGapPreset.md;
  const WBGap.lg({super.key})
    : size = 16,
      axis = Axis.vertical,
      _preset = _WBGapPreset.lg;
  const WBGap.xl({super.key})
    : size = 24,
      axis = Axis.vertical,
      _preset = _WBGapPreset.xl;

  @override
  Widget build(BuildContext context) {
    final data = WBTheme.of(context);
    final config = data.component<WBGapTheme>();
    final configured = switch (_preset) {
      _WBGapPreset.xs => config?.xs,
      _WBGapPreset.sm => config?.sm,
      _WBGapPreset.md => config?.md,
      _WBGapPreset.lg => config?.lg,
      _WBGapPreset.xl => config?.xl,
      null => size,
    };
    final resolved = configured ?? data.tokens.gapOverride ?? size;
    return SizedBox(
      width: axis == Axis.horizontal ? resolved : null,
      height: axis == Axis.vertical ? resolved : null,
    );
  }
}

enum _WBGapPreset { xs, sm, md, lg, xl }
