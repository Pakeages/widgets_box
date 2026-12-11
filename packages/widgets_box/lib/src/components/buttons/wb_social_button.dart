import 'package:widgets_box/src/foundation/theme/wb_theme.dart';

import 'dart:async';

import 'package:material_ui/material_ui.dart';

import 'wb_button.dart';

/// Authentication-provider branding is supplied by the host as an icon widget.
class WBSocialButton extends StatelessWidget {
  final String label;
  final WBButtonTheme? config;
  final ButtonStyle? style;
  final Widget? icon;
  final FutureOr<void> Function()? onPressed;
  final bool isLoading;
  const WBSocialButton({
    super.key,
    required this.label,
    this.config,
    this.style,
    this.icon,
    this.onPressed,
    this.isLoading = false,
  });
  @override
  Widget build(BuildContext context) => WBButton(
    config: WBButtonTheme(style: WBTheme.of(context).buttons?.socialStyle)
        .merge(config),
    style: style,
    label: label,
    icon: icon,
    onPressed: onPressed,
    isLoading: isLoading,
    variant: WBButtonVariant.secondary,
  );
}
