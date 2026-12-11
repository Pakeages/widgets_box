import 'package:material_ui/material_ui.dart';
import 'package:widgets_box/widgets_box.dart';
import 'package:widgets_box_app_tools/widgets_box_app_tools.dart';

import 'gallery_strings.dart';

import 'package:widgets_box_gallery/gallery/input_policy_demo.dart';

/// A runnable example: change the parent while nested scopes keep their own
/// overrides and inherit all remaining values. Actions and data stay local.
class ConfigurationGallery extends StatefulWidget {
  final GalleryStrings strings;
  const ConfigurationGallery({super.key, required this.strings});
  @override
  State<ConfigurationGallery> createState() => _ConfigurationGalleryState();
}

class _ConfigurationGalleryState extends State<ConfigurationGallery> {
  bool _rounded = true;
  @override
  Widget build(BuildContext context) {
    final s = widget.strings;
    final colors = Theme.of(context).colorScheme;
    return WBTheme(
      data: WBThemeData(
        tokens: const WBTokens(gap: 12),
        buttons: WBButtonTheme(height: 48, radius: _rounded ? 22 : 8),
        inputs: WBInputTheme(
          radius: 12,
          filled: true,
          fillColor: colors.surfaceContainerLow,
          borderColor: colors.outline,
        ),
        components: const [
          WBStatusBadgeTheme(showBorder: true, radius: 12),
          WBSheetTheme(radius: 24),
          WBPhoneFieldTheme(maxWidth: 600),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          WBSectionHeader(
            title: s.configuration,
            subtitle: s.configurationHint,
          ),
          const WBGap.md(),
          WBButton(
            key: const ValueKey('configuration-toggle'),
            label: s.changeRadius,
            variant: WBButtonVariant.secondary,
            onPressed: () => setState(() => _rounded = !_rounded),
          ),
          const WBGap.md(),
          _ConfigurationSample(title: s.packageDefaults, strings: s),
          const WBGap.md(),
          WBTheme(
            data: WBThemeData(
              buttons: WBButtonTheme(
                backgroundColor: colors.secondaryContainer,
                foregroundColor: colors.onSecondaryContainer,
              ),
            ),
            child: _ConfigurationSample(title: s.inheritedSection, strings: s),
          ),
          const WBGap.md(),
          _ConfigurationSample(
            title: s.instanceOverride,
            strings: s,
            localRadius: 4,
          ),
          const WBGap.md(),
          WBEmailField(title: s.email),
          const WBGap.md(),
          WBPhoneField(title: s.phone),
          const WBGap.xl(),
          WBTheme(
            data: inputPolicyDefaults,
            child: InputPolicyDemo(strings: s),
          ),
        ],
      ),
    );
  }
}

class _ConfigurationSample extends StatelessWidget {
  final String title;
  final GalleryStrings strings;
  final double? localRadius;
  const _ConfigurationSample({
    required this.title,
    required this.strings,
    this.localRadius,
  });
  @override
  Widget build(BuildContext context) {
    final data = WBTheme.of(context);
    final radius = localRadius ?? data.buttons?.radius ?? data.tokens.radius;
    return WBCard(
      style: WBCardStyle.bordered,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          WBSectionHeader(title: title),
          const WBGap.sm(),
          Text(strings.resolvedRadius(radius)),
          const WBGap.sm(),
          WBButton(
            label: strings.sheets,
            radius: localRadius,
            onPressed: () => WBSheets.show<void>(
              context,
              title: title,
              builder: (sheetContext) => SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    WBStatusBadge(label: strings.inheritedSection),
                    const WBGap.md(),
                    WBEmailField(title: strings.email),
                    const WBGap.md(),
                    WBButton(
                      label: WBLocalizations.of(sheetContext).close,
                      onPressed: () => Navigator.of(sheetContext).pop(),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
