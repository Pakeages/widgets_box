import 'package:material_ui/material_ui.dart';

/// State-wise inheritance: an unspecified state retains the lower layer.
extension WBButtonStyleMerge on ButtonStyle {
  ButtonStyle inherit(ButtonStyle? other) {
    if (other == null) return this;
    return other
        .merge(this)
        .copyWith(
          textStyle: _textStyle(textStyle, other.textStyle),
          backgroundColor: _state(backgroundColor, other.backgroundColor),
          foregroundColor: _state(foregroundColor, other.foregroundColor),
          overlayColor: _state(overlayColor, other.overlayColor),
          shadowColor: _state(shadowColor, other.shadowColor),
          surfaceTintColor: _state(surfaceTintColor, other.surfaceTintColor),
          elevation: _state(elevation, other.elevation),
          padding: _state(padding, other.padding),
          minimumSize: _state(minimumSize, other.minimumSize),
          fixedSize: _state(fixedSize, other.fixedSize),
          maximumSize: _state(maximumSize, other.maximumSize),
          iconColor: _state(iconColor, other.iconColor),
          iconSize: _state(iconSize, other.iconSize),
          side: _state(side, other.side),
          shape: _state(shape, other.shape),
          mouseCursor: _state(mouseCursor, other.mouseCursor),
        );
  }
}

WidgetStateProperty<T?>? _state<T>(
  WidgetStateProperty<T?>? parent,
  WidgetStateProperty<T?>? local,
) {
  if (local == null) return parent;
  if (parent == null) return local;
  return WidgetStateProperty.resolveWith(
    (states) => local.resolve(states) ?? parent.resolve(states),
  );
}

WidgetStateProperty<TextStyle?>? _textStyle(
  WidgetStateProperty<TextStyle?>? parent,
  WidgetStateProperty<TextStyle?>? local,
) {
  if (local == null) return parent;
  if (parent == null) return local;
  return WidgetStateProperty.resolveWith(
    (states) =>
        parent.resolve(states)?.merge(local.resolve(states)) ??
        local.resolve(states),
  );
}
