import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:widgets_box/widgets_box.dart';

import '../theme/wb_environment_switcher_theme.dart';

import 'wb_environment.dart';
import 'wb_environment_controller.dart';

/// Switching configuration and session cleanup remain explicit app callbacks.
class WBEnvironmentSwitcher extends StatelessWidget {
  const WBEnvironmentSwitcher({
    super.key,
    this.config,
    required this.controller,
    required this.label,
    this.decoration,
    this.style,
    this.dropdownColor,
    this.iconEnabledColor,
    this.iconDisabledColor,
    this.iconSize,
    this.itemHeight,
    this.menuMaxHeight,
    this.menuWidth,
    this.isExpanded,
    this.isDense,
    this.alignment,
    this.borderRadius,
    this.padding,
    this.onSelected,
    this.onError,
  });
  final WBEnvironmentSwitcherTheme? config;
  final WBEnvironmentController controller;
  final String label;
  final InputDecoration? decoration;
  final TextStyle? style;
  final Color? dropdownColor;
  final Color? iconEnabledColor;
  final Color? iconDisabledColor;
  final double? iconSize;
  final double? itemHeight;
  final double? menuMaxHeight;
  final double? menuWidth;
  final bool? isExpanded;
  final bool? isDense;
  final AlignmentGeometry? alignment;
  final BorderRadius? borderRadius;
  final EdgeInsetsGeometry? padding;

  final FutureOr<void> Function(WBEnvironment environment)? onSelected;
  final void Function(Object error)? onError;
  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: controller,
    builder: (context, _) {
      final settings =
          (WBTheme.of(context).component<WBEnvironmentSwitcherTheme>() ??
                  const WBEnvironmentSwitcherTheme())
              .merge(config);
      return InputDecorator(
        decoration: WBInputTheme.mergeDecoration(
          decoration,
          settings.decoration ?? const InputDecoration(),
        ).copyWith(labelText: label),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<String>(
            value: controller.selected.id,
            isExpanded: isExpanded ?? settings.isExpanded ?? true,
            isDense: isDense ?? settings.isDense ?? false,
            alignment:
                alignment ??
                settings.alignment ??
                AlignmentDirectional.centerStart,
            iconSize: iconSize ?? settings.iconSize ?? 24,
            itemHeight:
                itemHeight ?? settings.itemHeight ?? kMinInteractiveDimension,
            style: style ?? settings.style,
            dropdownColor: dropdownColor ?? settings.dropdownColor,
            iconEnabledColor: iconEnabledColor ?? settings.iconEnabledColor,
            iconDisabledColor: iconDisabledColor ?? settings.iconDisabledColor,
            menuMaxHeight: menuMaxHeight ?? settings.menuMaxHeight,
            menuWidth: menuWidth ?? settings.menuWidth,
            borderRadius: borderRadius ?? settings.borderRadius,
            padding: padding ?? settings.padding,

            items: [
              for (final environment in controller.environments)
                DropdownMenuItem(
                  value: environment.id,
                  child: Text(environment.label),
                ),
            ],
            onChanged: !controller.canSwitch || controller.isSelecting
                ? null
                : (id) async {
                    if (id == null || id == controller.selected.id) return;
                    final success = await controller.select(
                      id,
                      onSelected: onSelected,
                    );
                    if (!context.mounted) return;
                    if (!success) {
                      final error = controller.error;
                      if (error != null) onError?.call(error);
                      return;
                    }
                  },
          ),
        ),
      );
    },
  );
}
