import 'package:material_ui/material_ui.dart';
import 'package:widgets_box/widgets_box.dart';
import 'package:widgets_box_app_tools/widgets_box_app_tools.dart';

import 'package:widgets_box_gallery/gallery/gallery_strings.dart';

/// Shared example defaults: a ThemeData extension in the standalone app, or
/// an isolated application scope when embedded in the larger gallery.
const inputPolicyDefaults = WBThemeData(
  inputs: WBInputTheme(allowArabicLetters: false, radius: 12, borderWidth: 1.5),
);

class InputPolicyDemo extends StatefulWidget {
  const InputPolicyDemo({super.key, required this.strings});
  final GalleryStrings strings;
  @override
  State<InputPolicyDemo> createState() => _InputPolicyDemoState();
}

class _InputPolicyDemoState extends State<InputPolicyDemo> {
  bool _screenAllowsArabic = false;

  void _select(bool allowed) {
    FocusManager.instance.primaryFocus?.unfocus();
    setState(() => _screenAllowsArabic = allowed);
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.strings;
    final gap = WBTheme.of(context).tokens.gap;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        WBSectionHeader(title: s.policyTitle, subtitle: s.policyHint),
        const WBGap.md(),
        Text(s.policyAppDefaults),
        const WBGap.md(),
        Wrap(
          spacing: gap,
          runSpacing: gap,
          children: [
            Semantics(
              selected: !_screenAllowsArabic,
              child: WBButton(
                key: const ValueKey('policy-screen-default'),
                label: s.policyDefault,
                variant: !_screenAllowsArabic
                    ? WBButtonVariant.primary
                    : WBButtonVariant.secondary,
                onPressed: () => _select(false),
              ),
            ),
            Semantics(
              selected: _screenAllowsArabic,
              child: WBButton(
                key: const ValueKey('policy-screen-allowed'),
                label: s.policyAllowed,
                variant: _screenAllowsArabic
                    ? WBButtonVariant.primary
                    : WBButtonVariant.secondary,
                onPressed: () => _select(true),
              ),
            ),
          ],
        ),
        const WBGap.md(),
        // Null on the default screen inherits application blocking. The other
        // screen supplies only its policy; radius/border width still inherit.
        WBTheme(
          data: WBThemeData(
            inputs: WBInputTheme(
              allowArabicLetters: _screenAllowsArabic ? true : null,
            ),
          ),
          child: WBCard(
            style: WBCardStyle.bordered,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  _screenAllowsArabic
                      ? s.policyAllowedHint
                      : s.policyDefaultHint,
                ),
                const WBGap.md(),
                WBEmailField(
                  key: const ValueKey('policy-email'),
                  title: s.email,
                ),
                const WBGap.md(),
                WBPhoneField(
                  key: const ValueKey('policy-phone'),
                  title: s.phone,
                  // Changing geometry does not override the screen policy.
                  inputConfig: _screenAllowsArabic
                      ? const WBInputTheme(radius: 8)
                      : null,
                ),
                const WBGap.md(),
                WBPasswordField(
                  key: const ValueKey('policy-password'),
                  title: s.password,
                  // A direct field value wins over the current screen.
                  allowArabicLetters: !_screenAllowsArabic,
                ),
              ],
            ),
          ),
        ),
        const WBGap.md(),
        Text(s.policyPrecedence),
        const WBGap.sm(),
        Text(s.policyInheritance),
      ],
    );
  }
}
