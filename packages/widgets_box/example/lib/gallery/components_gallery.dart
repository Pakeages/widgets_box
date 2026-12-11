import 'package:material_ui/material_ui.dart';
import 'package:widgets_box/widgets_box.dart';

import 'gallery_strings.dart';

class ComponentsGallery extends StatelessWidget {
  final GalleryStrings strings;
  const ComponentsGallery({super.key, required this.strings});
  @override
  Widget build(BuildContext context) {
    final s = strings;
    final theme = Theme.of(context);
    final messages = WBValidationMessages(WBLocalizations.of(context));
    final panels = [
      WBCard(
        style: WBCardStyle.bordered,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(s.actions, style: theme.textTheme.titleMedium),
            const WBGap.sm(),
            Text(s.actionHint),
            const WBGap.lg(),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                WBButton(
                  label: s.save,
                  icon: const Icon(Icons.check, size: 18),
                  onPressed: () => WBToast.success(context, s.saved),
                ),
                WBButton(
                  label: s.secondary,
                  variant: WBButtonVariant.secondary,
                  onPressed: () {},
                ),
                WBButton(label: s.disabled, enabled: false),
              ],
            ),
            const WBGap.lg(),
            WBButton(
              label: s.sheets,
              variant: WBButtonVariant.tertiary,
              onPressed: () => WBSheets.show<void>(
                context,
                title: s.sheetTitle,
                builder: (context) => SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(s.sheetBody),
                      const WBGap.lg(),
                      WBEmailField(title: s.email),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      WBCard(
        style: WBCardStyle.bordered,
        child: Form(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(s.form, style: theme.textTheme.titleMedium),
              const WBGap.sm(),
              Text(s.formHint),
              const WBGap.lg(),
              WBEmailField(
                title: s.email,
                validator: messages.validator(WBValidators.email),
              ),
              const WBGap.lg(),
              WBPasswordField(title: s.password),
              const WBGap.lg(),
              const WBPinField(length: 6),
            ],
          ),
        ),
      ),
      WBCard(
        style: WBCardStyle.bordered,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(s.content, style: theme.textTheme.titleMedium),
            const WBGap.lg(),
            WBListRow(
              title: s.library,
              subtitle: s.libraryHint,
              leading: const WBAvatar(displayName: 'Widgets Box'),
              onTap: () => WBToast.info(context, s.libraryHint),
            ),
            const WBGap.lg(),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: WBStatusBadge(label: s.ready),
            ),
            const WBGap.sm(),
            WBDetailRow(label: s.components, value: '1.0'),
          ],
        ),
      ),
    ];
    return LayoutBuilder(
      builder: (context, bounds) => Wrap(
        spacing: 16,
        runSpacing: 16,
        children: [
          for (final panel in panels)
            SizedBox(
              width: bounds.maxWidth >= 760
                  ? (bounds.maxWidth - 16) / 2
                  : bounds.maxWidth,
              child: panel,
            ),
        ],
      ),
    );
  }
}
