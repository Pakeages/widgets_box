# widgets_box_app_tools

Optional app integration adapters for Widgets Box: scoped environment selection, injectable app metadata, tree restart, explicit attribution, cached raster/SVG/file images, Lottie and country-aware phone input.

The host owns environment persistence, session/network reinitialization, branding, URLs and error recovery. Environment switching is disabled in release by default; choose the production initial environment in the host. No plugin initializes from merely importing this library.

This package does not depend on Shorebird. Full workspace setup and migration details: [Widgets Box](https://github.com/Pakeages/widgets_box). This 1.0 development version has not been published.

## Typed presentation configuration

Register optional themes in core `WBThemeData.components`; the core library never imports this package. Each wrapper resolves explicit instance properties, its local `config`, the nearest inherited typed configuration, then its existing Flutter theme/defaults. Nested `WBTheme` scopes inherit missing fields; `false`, zero and empty values override parents. Text styles and the phone/environment `InputDecoration` configurations merge missing fields across scopes and local configs. Other non-null objects replace their field, including widget placeholders and the vendor legacy search decoration. Explicit widget styles remain direct overrides; compose them with Flutter `TextStyle.merge` when needed.

```dart
WBTheme(
  data: const WBThemeData(components: [
    WBCachedImageTheme(fit: BoxFit.contain, fadeInDuration: Duration.zero),
    WBPhoneFieldTheme(maxWidth: 420),
    WBCountryPickerTheme(showDropDownButton: true, hideSearch: false),
    WBAppVersionTheme(textAlign: TextAlign.end),
  ]),
  child: WBPhoneField(
    decoration: const InputDecoration(helperText: 'Phone number'),
    options: const WBInputOptions(textInputAction: TextInputAction.next),
    countryPickerConfig: const WBCountryPickerTheme(showFlag: false),
  ),
)
```

| Adapter | Typed configuration and actual consumers |
| --- | --- |
| `WBPhoneField` | `WBPhoneFieldTheme`: width and decoration; shared `WBInputTheme` controls its composed `WBTextField`. Instance `inputConfig`, `decoration` and `WBInputOptions` forward to that field. Country settings use separate `countryPickerConfig`. Controllers, values, favorites, validation and actions stay local. |
| Country selector/dialog | `WBCountryPickerTheme`: flag visibility/size/decoration, labels and search styles, padding, header/search/close visibility, dialog versus sheet presentation, size, surfaces, barrier, layout and search decoration. The vendor compatibility theme/localization bridge remains isolated; numeric selector/input stay LTR while labels/errors follow ambient direction. `searchDecoration` is the vendor's legacy Flutter Material type because country_code_picker 3.4.1 has not migrated to `material_ui`. |
| `WBCachedImage` | `WBCachedImageTheme`: dimensions, fit, clipping, tint/blend, placeholder/error/fallback, memory cache size, raster fades and old-image behavior. Dimensions/fit/fallback apply to raster, SVG, assets and native files; raster network cache/fade settings only apply where the underlying renderer supports them. URLs/headers stay instance-owned. Web file access remains unsupported with explicit fallback. |
| `WBLottieProgress` | `WBLottieProgressTheme`: dimensions, fit/alignment, fallback, animation and repeat. Accessibility reduced motion always disables animation/repeat. A local custom animation builder owns its rendering and receives the resolved motion permission. Asset and semantics label stay local. |
| `WBAppVersion` | `WBAppVersionTheme`: text style, alignment, overflow, max lines and loading/error fallback widgets. Flutter bodySmall remains the default. Local loading/error/content builders own alternative presentation; injectable source remains cached across theme changes. |
| `WBPoweredBy` | `WBPoweredByTheme`: label style, wrap spacing/alignment, padding, ink border and interaction colors. Label, mark, destination, launcher and error handling stay host-owned; the interactive wrapper retains its default minimum 44px target. |
| `WBEnvironmentSwitcher` | `WBEnvironmentSwitcherTheme`: decoration, text and icon styles/colors, menu surface/dimensions, density, expansion, item height, alignment, border radius and padding. Explicit label supplies the decorator label; Flutter input/dropdown themes own omitted styling. Controller selection, persistence and post-selection actions remain host-owned. |

`WBAppRestarter`, `WBEnvironment`, `WBEnvironmentController`, `WBAppInfo`, metadata sources and `WBPhoneNumber` provide lifecycle/data/actions rather than display. They intentionally have no presentation theme. Configuring adapters never initializes a plugin, restarts the tree, changes an environment or reads metadata again. Configuration covers these wrapper surfaces, not every native platform/plugin option. Theme changes preserve existing source/controller ownership and failure handling.
