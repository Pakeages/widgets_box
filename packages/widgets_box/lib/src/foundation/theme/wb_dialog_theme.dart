import 'package:material_ui/material_ui.dart';

import 'wb_component_theme.dart';

/// Sparse presentation defaults for Dialog.
class WBDialogTheme extends WBComponentTheme<WBDialogTheme> {
  const WBDialogTheme({
    this.barrierDismissible,
    this.useRootNavigator,
    this.useSafeArea,
    this.requestFocus,
    this.barrierColor,
    this.backgroundColor,
    this.surfaceTintColor,
    this.elevation,
    this.shape,
    this.clipBehavior,
    this.constraints,
    this.insetPadding,
    this.titlePadding,
    this.contentPadding,
    this.actionsPadding,
    this.alignment,
    this.titleStyle,
    this.contentStyle,
    this.actionStyle,
    this.confirmColor,
    this.destructiveColor,
    this.cancelColor,
    this.scrollable,
    this.dialogBuilder,
  });
  final bool? barrierDismissible;
  final bool? useRootNavigator;
  final bool? useSafeArea;
  final bool? requestFocus;
  final Color? barrierColor;
  final Color? backgroundColor;
  final Color? surfaceTintColor;
  final double? elevation;
  final ShapeBorder? shape;
  final Clip? clipBehavior;
  final BoxConstraints? constraints;
  final EdgeInsets? insetPadding;
  final EdgeInsetsGeometry? titlePadding;
  final EdgeInsetsGeometry? contentPadding;
  final EdgeInsetsGeometry? actionsPadding;
  final AlignmentGeometry? alignment;
  final TextStyle? titleStyle;
  final TextStyle? contentStyle;
  final TextStyle? actionStyle;
  final Color? confirmColor;
  final Color? destructiveColor;
  final Color? cancelColor;
  final bool? scrollable;
  final TransitionBuilder? dialogBuilder;
  @override
  WBDialogTheme merge(WBDialogTheme? other) => WBDialogTheme(
    barrierDismissible: other?.barrierDismissible ?? barrierDismissible,
    useRootNavigator: other?.useRootNavigator ?? useRootNavigator,
    useSafeArea: other?.useSafeArea ?? useSafeArea,
    requestFocus: other?.requestFocus ?? requestFocus,
    barrierColor: other?.barrierColor ?? barrierColor,
    backgroundColor: other?.backgroundColor ?? backgroundColor,
    surfaceTintColor: other?.surfaceTintColor ?? surfaceTintColor,
    elevation: other?.elevation ?? elevation,
    shape: other?.shape ?? shape,
    clipBehavior: other?.clipBehavior ?? clipBehavior,
    constraints: other?.constraints ?? constraints,
    insetPadding: other?.insetPadding ?? insetPadding,
    titlePadding: other?.titlePadding ?? titlePadding,
    contentPadding: other?.contentPadding ?? contentPadding,
    actionsPadding: other?.actionsPadding ?? actionsPadding,
    alignment: other?.alignment ?? alignment,
    titleStyle: titleStyle?.merge(other?.titleStyle) ?? other?.titleStyle,
    contentStyle:
        contentStyle?.merge(other?.contentStyle) ?? other?.contentStyle,
    actionStyle: actionStyle?.merge(other?.actionStyle) ?? other?.actionStyle,
    confirmColor: other?.confirmColor ?? confirmColor,
    destructiveColor: other?.destructiveColor ?? destructiveColor,
    cancelColor: other?.cancelColor ?? cancelColor,
    scrollable: other?.scrollable ?? scrollable,
    dialogBuilder: other?.dialogBuilder ?? dialogBuilder,
  );
  @override
  List<Object?> get values => [
    barrierDismissible,
    useRootNavigator,
    useSafeArea,
    requestFocus,
    barrierColor,
    backgroundColor,
    surfaceTintColor,
    elevation,
    shape,
    clipBehavior,
    constraints,
    insetPadding,
    titlePadding,
    contentPadding,
    actionsPadding,
    alignment,
    titleStyle,
    contentStyle,
    actionStyle,
    confirmColor,
    destructiveColor,
    cancelColor,
    scrollable,
    dialogBuilder,
  ];
}
