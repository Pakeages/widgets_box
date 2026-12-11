import 'package:material_ui/material_ui.dart';

import 'wb_component_theme.dart';

/// Sparse presentation defaults for Sheet.
class WBSheetTheme extends WBComponentTheme<WBSheetTheme> {
  const WBSheetTheme({
    this.showHandle,
    this.isDismissible,
    this.isScrollControlled,
    this.useSafeArea,
    this.useRootNavigator,
    this.enableDrag,
    this.requestFocus,
    this.backgroundColor,
    this.barrierColor,
    this.radius,
    this.elevation,
    this.scrollControlDisabledMaxHeightRatio,
    this.padding,
    this.shape,
    this.clipBehavior,
    this.constraints,
    this.titleStyle,
    this.subtitleStyle,
    this.titleAlign,
    this.subtitleAlign,
    this.subtitleGap,
    this.headerGap,
    this.handleBuilder,
    this.handleColor,
    this.handleSize,
    this.handleMargin,
  });
  final bool? showHandle;
  final bool? isDismissible;
  final bool? isScrollControlled;
  final bool? useSafeArea;
  final bool? useRootNavigator;
  final bool? enableDrag;
  final bool? requestFocus;
  final Color? backgroundColor;
  final Color? barrierColor;
  final double? radius;
  final double? elevation;
  final double? scrollControlDisabledMaxHeightRatio;
  final EdgeInsetsGeometry? padding;
  final ShapeBorder? shape;
  final Clip? clipBehavior;
  final BoxConstraints? constraints;
  final TextStyle? titleStyle;
  final TextStyle? subtitleStyle;
  final TextAlign? titleAlign;
  final TextAlign? subtitleAlign;
  final double? subtitleGap;
  final double? headerGap;
  final WidgetBuilder? handleBuilder;
  final Color? handleColor;
  final Size? handleSize;
  final EdgeInsetsGeometry? handleMargin;
  @override
  WBSheetTheme merge(WBSheetTheme? other) => WBSheetTheme(
    showHandle: other?.showHandle ?? showHandle,
    isDismissible: other?.isDismissible ?? isDismissible,
    isScrollControlled: other?.isScrollControlled ?? isScrollControlled,
    useSafeArea: other?.useSafeArea ?? useSafeArea,
    useRootNavigator: other?.useRootNavigator ?? useRootNavigator,
    enableDrag: other?.enableDrag ?? enableDrag,
    requestFocus: other?.requestFocus ?? requestFocus,
    backgroundColor: other?.backgroundColor ?? backgroundColor,
    barrierColor: other?.barrierColor ?? barrierColor,
    radius: other?.radius ?? radius,
    elevation: other?.elevation ?? elevation,
    scrollControlDisabledMaxHeightRatio:
        other?.scrollControlDisabledMaxHeightRatio ??
        scrollControlDisabledMaxHeightRatio,
    padding: other?.padding ?? padding,
    shape: other?.shape ?? (other?.radius == null ? shape : null),
    clipBehavior: other?.clipBehavior ?? clipBehavior,
    constraints: other?.constraints ?? constraints,
    titleStyle: titleStyle?.merge(other?.titleStyle) ?? other?.titleStyle,
    subtitleStyle:
        subtitleStyle?.merge(other?.subtitleStyle) ?? other?.subtitleStyle,
    titleAlign: other?.titleAlign ?? titleAlign,
    subtitleAlign: other?.subtitleAlign ?? subtitleAlign,
    subtitleGap: other?.subtitleGap ?? subtitleGap,
    headerGap: other?.headerGap ?? headerGap,
    handleBuilder: other?.handleBuilder ?? handleBuilder,
    handleColor: other?.handleColor ?? handleColor,
    handleSize: other?.handleSize ?? handleSize,
    handleMargin: other?.handleMargin ?? handleMargin,
  );
  @override
  List<Object?> get values => [
    showHandle,
    isDismissible,
    isScrollControlled,
    useSafeArea,
    useRootNavigator,
    enableDrag,
    requestFocus,
    backgroundColor,
    barrierColor,
    radius,
    elevation,
    scrollControlDisabledMaxHeightRatio,
    padding,
    shape,
    clipBehavior,
    constraints,
    titleStyle,
    subtitleStyle,
    titleAlign,
    subtitleAlign,
    subtitleGap,
    headerGap,
    handleBuilder,
    handleColor,
    handleSize,
    handleMargin,
  ];
}
