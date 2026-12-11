import 'configuration_gallery.dart';

import 'package:material_ui/material_ui.dart';
import 'package:widgets_box/widgets_box.dart';

import 'gallery_strings.dart';
import 'components_gallery.dart';
import 'states_gallery.dart';
import 'tools_gallery.dart';

class GalleryScreen extends StatefulWidget {
  final bool arabic;
  final bool dark;
  final VoidCallback onLocale;
  final VoidCallback onTheme;
  const GalleryScreen({
    super.key,
    required this.arabic,
    required this.dark,
    required this.onLocale,
    required this.onTheme,
  });
  @override
  State<GalleryScreen> createState() => _GalleryScreenState();
}

class _GalleryScreenState extends State<GalleryScreen> {
  late int _section =
      int.tryParse(Uri.base.queryParameters['section'] ?? '') ?? 0;
  @override
  Widget build(BuildContext context) {
    final s = GalleryStrings(widget.arabic);
    final theme = Theme.of(context);
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1100),
              child: Padding(
                padding: WBTheme.of(context).tokens.cardPadding,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Wrap(
                      alignment: WrapAlignment.spaceBetween,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: 12,
                      runSpacing: 12,
                      children: [
                        const Text('Widgets Box'),
                        Wrap(
                          spacing: 8,
                          children: [
                            WBButton(
                              label: widget.arabic ? 'English' : 'العربية',
                              onPressed: widget.onLocale,
                              variant: WBButtonVariant.tertiary,
                            ),
                            WBButton(
                              label: widget.dark ? s.dark : s.light,
                              icon: Icon(
                                widget.dark
                                    ? Icons.dark_mode_outlined
                                    : Icons.light_mode_outlined,
                              ),
                              onPressed: widget.onTheme,
                              variant: WBButtonVariant.secondary,
                            ),
                          ],
                        ),
                      ],
                    ),
                    const WBGap.xl(),
                    Text(s.preview, style: theme.textTheme.labelMedium),
                    const WBGap.sm(),
                    Text(s.subtitle, style: theme.textTheme.titleLarge),
                    const WBGap.xl(),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        for (final (index, label) in [
                          s.components,
                          s.states,
                          s.tools,
                          s.configuration,
                        ].indexed)
                          WBButton(
                            label: label,
                            variant: _section == index
                                ? WBButtonVariant.primary
                                : WBButtonVariant.tertiary,
                            onPressed: () => setState(() => _section = index),
                          ),
                      ],
                    ),
                    const WBGap.xl(),
                    switch (_section) {
                      1 => StatesGallery(strings: s),
                      2 => ToolsGallery(strings: s),
                      3 => ConfigurationGallery(strings: s),
                      _ => ComponentsGallery(strings: s),
                    },
                    const WBGap.xl(),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
