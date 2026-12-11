import 'package:widgets_box/src/foundation/theme/wb_theme.dart';
import 'package:widgets_box/src/foundation/theme/wb_avatar_theme.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgets_box/src/foundation/extensions/initials_extension.dart';

class WBAvatar extends StatelessWidget {
  final Clip? clipBehavior;
  final TextStyle? textStyle;
  final String displayName;
  final Widget? image;
  final double? size;
  final Color? backgroundColor;
  final Color? foregroundColor;
  const WBAvatar({
    this.clipBehavior,
    this.textStyle,
    super.key,
    required this.displayName,
    this.image,
    this.size,
    this.backgroundColor,
    this.foregroundColor,
  });
  @override
  Widget build(BuildContext context) {
    final config = WBTheme.of(context).component<WBAvatarTheme>();
    final clipBehavior =
        this.clipBehavior ?? config?.clipBehavior ?? Clip.antiAlias;
    final textStyle =
        config?.textStyle?.merge(this.textStyle) ?? this.textStyle;
    final size = this.size ?? config?.size ?? 40;
    final backgroundColor = this.backgroundColor ?? config?.backgroundColor;
    final foregroundColor = this.foregroundColor ?? config?.foregroundColor;

    final scheme = Theme.of(context).colorScheme;
    return Semantics(
      label: displayName,
      image: true,
      child: ExcludeSemantics(
        child: Container(
          width: size,
          height: size,
          clipBehavior: clipBehavior,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: backgroundColor ?? scheme.primaryContainer,
          ),
          alignment: Alignment.center,
          child:
              image ??
              Text(
                displayName.initials,
                style: (textStyle ?? Theme.of(context).textTheme.labelLarge)
                    ?.copyWith(
                      color: foregroundColor ?? scheme.onPrimaryContainer,
                    ),
              ),
        ),
      ),
    );
  }
}
