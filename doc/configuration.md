# Configuration and inheritance

All configuration is application-scoped, immutable by contract, and has no global mutable manager. Treat supplied collections as immutable; prefer const configurations. Import `package:widgets_box/widgets_box.dart`. Optional adapters export their own theme types from their own packages.

## Precedence

1. Explicit widget/call properties and its local `config` / `configuration`.
2. Focused component configuration or named family.
3. Inherited package dimensions/tokens.
4. Flutter's component/color/text themes, then built-in component fallbacks.

Within a button, direct properties override its native `style`; its local config overrides inherited variant styles. Variant styles refine family styles. Native ButtonStyle state properties inherit unspecified states independently. TextStyle fields merge, respecting `inherit: false`. A null value means inherit, while false, zero, an empty string and empty padding are real values.

`WBThemeData.defaults` is sparse: it does not inject a fixed width/radius/height into every family. WBTokens exposes usable fallback values, but only explicitly supplied token overrides outrank Flutter component themes. Field height and button height are minimums; Flutter visual density, content and accessibility scaling remain relevant.

## Application-wide configuration

```dart
MaterialApp(
  supportedLocales: WBLocalizations.supportedLocales,
  localizationsDelegates: WBLocalizations.delegates,
  theme: ThemeData(
    colorScheme: ColorScheme.fromSeed(seedColor: brandColor),
    extensions: const [
      WBThemeData(
        tokens: WBTokens(gap: 12),
        buttons: WBButtonTheme(
          height: 48,
          radius: 18,
          style: ButtonStyle(visualDensity: VisualDensity.standard),
        ),
        inputs: WBInputTheme(
          radius: 12,
          borderWidth: 1.5,
          decoration: InputDecoration(contentPadding: EdgeInsets.all(14)),
        ),
        cards: WBCardTheme(radius: 16, padding: EdgeInsets.all(16)),
        toasts: WBToastTheme(duration: Duration(seconds: 4)),
        components: [
          WBStatusBadgeTheme(showBorder: true, radius: 10),
          WBSheetTheme(radius: 24),
          WBImageTheme(radius: 12, fit: BoxFit.cover),
        ],
      ),
    ],
  ),
  home: WBToastHost(child: MyPage()),
);
```

`brandColor` and `MyPage` above belong to the consuming application. Give dark mode its own ThemeData/ColorScheme. ThemeData extensions provide application defaults; `WBTheme` creates a partial subtree override. Scopes also work above MaterialApp and below a nested Flutter Theme.

## Arabic-letter policy

`WBInputTheme(allowArabicLetters: false)` blocks Arabic letters in email, phone, password and confirmation. `true` allows them; omitted/null inherits. Set application defaults through `WBThemeData.inputs` in `ThemeData.extensions`; use a nested `WBTheme` for a screen/section. Precedence: direct field `allowArabicLetters` > field `config.allowArabicLetters` (phone: `inputConfig`) > nearest inherited `inputs.allowArabicLetters` > false. Sparse local configs inherit this flag and explicit false overrides true.

The [README example](../README.md#arabic-letter-input-policy) shows all three scopes together. Generic text inputs and country searches remain unrestricted. Updating a scope changes future edits, preserves existing controller values and does not affect siblings. Theme merges/copyWith/equality include this nullable property. Caller-installed formatters remain authoritative; allowing input does not remove an explicitly installed guard.

## Partial local inheritance

```dart
WBTheme(
  data: const WBThemeData(
    buttons: WBButtonTheme(height: 56),
    inputs: WBInputTheme(borderWidth: 2),
    components: [WBStatusBadgeTheme(leadingDot: true)],
  ),
  child: Column(
    children: [
      WBButton(label: saveLabel, onPressed: save),
      WBButton(label: specialLabel, radius: 4, onPressed: save),
      WBEmailField(title: emailLabel),
    ],
  ),
);
```

The first button inherits radius 18 and becomes at least 56 high. The second keeps its explicit radius 4. Inputs keep inherited padding/radius while changing border width. Status badges inherit showBorder/radius while adding a dot. Sibling scopes are unaffected. These labels/callbacks are caller-owned.

For larger per-instance overrides use `WBButton(config: WBButtonTheme(...))`, `WBTextField(config: WBInputTheme(...))`, and the focused component's `configuration:` parameter, for example `WBImage(configuration: WBImageTheme(...))`. Optional adapters use `config:`. Constructors retain their direct properties. Email, number, password and confirm-password fields forward local input config/decoration; phone forwards `inputConfig`, `decoration`, `options` and `countryPickerConfig`.

Read resolved values using `WBTheme.of(context)` and `data.component<WBStatusBadgeTheme>()`. Add a new focused extension by implementing `WBComponentTheme<MyTheme>` with nullable fields, field-wise `merge` and `values`; register instances in `components`. This keeps optional dependencies outside the core. The registry has typed entries, not string keys or dynamic public maps. For the four named families, use buttons/inputs/cards/toasts directly.

`WBThemeData.merge` performs inheritance. Its root `copyWith` replaces explicitly supplied top-level fields; use merge for partial inheritance. Native InputDecoration nullable fields and text styles merge; native non-nullable constructor flags are explicit values when supplying a decoration. Built-in field composition preserves inherited sizing flags. The legacy country vendor's searchDecoration is an atomic vendor-native object; replace it completely when customizing it. To suppress an inherited presentation value, provide a neutral concrete value, e.g. false, EdgeInsets.zero, BorderRadius.zero, SizedBox.shrink(), or `gradientEnabled: false`.

## Component coverage

| Components | Configuration / extension point |
| --- | --- |
| WBButton, WBIconButton, WBSocialButton | WBButtonTheme: dimensions, per-variant/native ButtonStyle, states, colors, border, typography, gradient, progress builder; iconStyle/socialStyle specialize composed actions |
| WBTextLink | WBTextLinkTheme |
| WBTextField, email/number/password/confirm-password | WBInputTheme, partial InputDecoration, native WBInputOptions; controllers, validation and password protection stay local |
| Dropdown, date, PIN, field labels | WBDropdownTheme, WBDateTheme, WBPinTheme, WBFieldLabelTheme; dropdown/date also consume the input family |
| Cards and media cards | WBCardTheme, including contextual thumbnail shape/size and surface/border/shadow/layout |
| Amount, arrow, detail/divider/list rows, icon box | WBAmountTextTheme, WBArrowTheme, WBDetailRowTheme, WBDividerTextTheme, WBListRowTheme, WBIconBoxTheme |
| Status, positioned status, badge, tag | WBStatusTheme, WBPositionedStatusTheme, WBStatusBadgeTheme, WBTagTheme |
| Dots, ratings, headings, welcome | WBPageDotsTheme, WBRatingBarTheme, WBSectionHeaderTheme, WBWelcomeTheme |
| Gaps, horizontal/sliver lists | WBGapTheme, WBHorizontalListTheme, WBSliverListTheme; separator/item builders remain instance-owned |
| Avatar and image | WBAvatarTheme, WBImageTheme, including image placeholder/fallback slots |
| Empty/error/progress/refresh | WBEmptyStateTheme, WBErrorStateTheme, WBProgressTheme, WBRefreshIndicatorTheme |
| State view | WBStateViewTheme: loading/empty/initial/error/refresh-status builders, progress/skeleton/refresh presentation; supplied data/retry callbacks remain local |
| Sheets/dialogs | WBSheetTheme, WBDialogTheme: wrapper/native options/styles/builders; Cupertino keeps its adaptive shell unless custom-built |
| Toasts | WBToastTheme; per-call config overrides host defaults and preserves invocation scope |
| Optional cached images / Lottie | WBCachedImageTheme, WBLottieProgressTheme |
| Optional phone and country dialog | WBPhoneFieldTheme, WBCountryPickerTheme plus WBInputTheme |
| Optional app version, attribution, environment | WBAppVersionTheme, WBPoweredByTheme, WBEnvironmentSwitcherTheme |
| Optional installed patch caption | WBPatchCaptionTheme, independently exported by widgets_box_shorebird |

Restart, state/data contracts, validation, formatting, separators and extensions have no standalone visual surface to theme. Their inputs, application actions, destinations, sources, network headers and controllers remain explicit application dependencies. Theme hooks do not change permissions, required validation, PIN secrecy or reduced-motion safeguards.

## Routes and updates

Normal scopes update their dependents when parent/theme values change, including constant child widgets. Dialogs and sheets capture the invocation scope through InheritedTheme. Like Flutter's own route theme capture, the captured custom configuration is a snapshot; reopen the route to capture subsequent scope changes. Toast duration/style are resolved for each invocation and remain valid after the invoking child disappears; no caller BuildContext is retained.

## Runnable example and verification

Run the gallery from `packages/widgets_box/example`, then select **Configuration / الإعدادات**. Toggle the parent radius: two buttons inherit 22 → 8 while the instance override stays at 4. Open a sheet in the inherited section and inspect the inherited inputs/badge. Web query `?section=3&locale=ar&theme=dark&scale=1.6` opens a reproducible local preview. Source: `packages/widgets_box/example/lib/gallery/configuration_gallery.dart`.

See verification.md for actual test/build results and evidence. No package publication, push, store or OTA release is part of this work.
