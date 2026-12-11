import 'package:widgets_box/src/foundation/theme/wb_theme.dart';

import 'dart:async';

import 'package:material_ui/material_ui.dart';

import 'wb_button.dart';

/// Labelled icon action with the same lifecycle and theme as a normal button.
class WBIconButton extends StatelessWidget {
  final Widget icon;
  final String label;
  final WBButtonTheme? config;
  final ButtonStyle? style;
  final FutureOr<void> Function()? onPressed;
  final bool enabled;
  final bool isLoading;
  final FocusNode? focusNode;
  final WBButtonVariant variant;
  const WBIconButton({
    super.key,
    required this.icon,
    required this.label,
    this.config,
    this.style,
    this.onPressed,
    this.enabled = true,
    this.isLoading = false,
    this.focusNode,
    this.variant = WBButtonVariant.tertiary,
  });
  @override
  Widget build(BuildContext context) => Tooltip(
    message: label,
    child: WBButton(
      config: WBButtonTheme(style: WBTheme.of(context).buttons?.iconStyle)
          .merge(config),
      style: style,
      label: label,
      onPressed: onPressed,
      enabled: enabled,
      isLoading: isLoading,
      focusNode: focusNode,
      variant: variant,
      child: Semantics(label: label, child: icon),
    ),
  );
}
