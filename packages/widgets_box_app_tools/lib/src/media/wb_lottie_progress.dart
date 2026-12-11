import 'package:material_ui/material_ui.dart';
import 'package:widgets_box/widgets_box.dart';

import '../theme/wb_lottie_progress_theme.dart';

import 'package:lottie/lottie.dart';

class WBLottieProgress extends StatelessWidget {
  const WBLottieProgress({
    super.key,
    this.config,
    this.asset,
    this.animationBuilder,
    this.width,
    this.height,
    this.semanticLabel,
    this.fallback,
    this.fit,
    this.alignment,
    this.animate,
    this.repeat,
  }) : assert(asset != null || animationBuilder != null);
  final WBLottieProgressTheme? config;
  final String? asset;
  final Widget Function(BuildContext, bool animate)? animationBuilder;
  final double? width, height;
  final String? semanticLabel;
  final Widget? fallback;
  final BoxFit? fit;
  final AlignmentGeometry? alignment;
  final bool? animate, repeat;
  @override
  Widget build(BuildContext context) {
    final settings =
        (WBTheme.of(context).component<WBLottieProgressTheme>() ??
                const WBLottieProgressTheme())
            .merge(config);
    final width = this.width ?? settings.width;
    final height = this.height ?? settings.height;
    final animate =
        !MediaQuery.disableAnimationsOf(context) &&
        (this.animate ?? settings.animate ?? true);
    final repeat = animate && (this.repeat ?? settings.repeat ?? true);
    final fit = this.fit ?? settings.fit ?? BoxFit.contain;
    final alignment = this.alignment ?? settings.alignment ?? Alignment.center;
    final fallback =
        this.fallback ??
        settings.fallback ??
        const CircularProgressIndicator.adaptive();
    final content =
        animationBuilder?.call(context, animate) ??
        Lottie.asset(
          asset!,
          animate: animate,
          repeat: repeat,
          fit: fit,
          alignment: alignment,
          width: width,
          height: height,
          errorBuilder: (_, _, _) => fallback,
        );
    return Semantics(
      label: semanticLabel,
      child: SizedBox(width: width, height: height, child: content),
    );
  }
}
