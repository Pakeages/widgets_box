# Migrating to Widgets Box 1.0

This is an intentionally breaking API and repository layout. There is no legacy alias barrel. Do not update consuming applications automatically; select a tested revision and migrate each app in its own authorized task. Nothing in this repository change publishes a package or app.

## Dependency locations

For a Git dependency, point at `path: packages/widgets_box` inside this repository. Add `packages/widgets_box_app_tools` or `packages/widgets_box_shorebird` only if used. The root is a workspace, not an importable Flutter library. Workspace-local optional packages use `widgets_box: ^1.0.0`; until registry publication, external multi-package consumers must explicitly override that dependency to the same local/Git revision (or consume the whole workspace). No registry publication is assumed.

Minimum verified toolchain is Flutter 3.50.1 / Dart 3.14.0. Material/Cupertino imports migrate to `material_ui` / `cupertino_ui`; core uses their current theme primitives. Do not import implementation paths under another package's `src`.

## API map

| Previous API / responsibility | New home / replacement |
| --- | --- |
| MainButton / WBButton inheritance helpers / WBButton.icon | WBButton(label:, icon: Widget, variant: WBButtonVariant); WBIconButton for icon-only actions |
| MainButtonEnum / WBButtonType | WBButtonVariant.primary/secondary/tertiary/destructive |
| isDisable / disableColor / labelColor / contentPadding | enabled / disabledBackgroundColor / foregroundColor / padding |
| ImageWidget / IconType / SVG button factories | Caller-supplied `icon` widget; optional SVG/image adapter |
| MainTextField / WBTextField.email/password/number/confirmPassword | WBTextField / WBEmailField / WBPasswordField / WBNumberField / WBConfirmPasswordField |
| WBTextField.phone and country picker | WBPhoneField in app_tools; retains national trunk zero for proper parsing |
| Input passthrough parameters | Frequent parameters on WBTextField; cursor/menu/formatters/restoration/scroll and other native options in WBInputOptions |
| WidgetsBoxConfigProvider(config:) / WidgetsBoxConfig | WBTheme(data:) / WBThemeData, also usable as Flutter ThemeExtension |
| ButtonConfig/TextFieldConfig/WBCardConfig/ToastConfig | WBButtonTheme/WBInputTheme/WBCardTheme/WBToastTheme; WBThemeData.buttons/inputs/cards/toasts |
| SmartScreen / WBScreen booleans | WBStateView<T> + WBViewState<T>; explicit loading/empty/error/data/refresh states |
| SmartLoadingWidget / WBLoading with IndicatorType | WBProgress(child: ...); WBLottieProgress in app_tools or any supplied GIF/animation widget |
| SmartEmptyWidget, EmptyType image/custom variants | WBEmptyState(title:, subtitle:, illustration:, action:, onRetry:); WBErrorState for errors |
| SmartCachedImages / WBCachedImage | WBCachedImage in app_tools; core WBImage takes an image provider or child |
| SmartUserImage / WBUserImage / DefaultProfileImage / CircleImageWidget | WBAvatar(displayName:, image: Widget, size:) with optional image adapter as child |
| SmartWelcomeWidget / implicit clock greeting | WBWelcome(displayName:, reference:, dateLabel:, leading:, trailing:) |
| SmartStatusWidget / StatusWidget / SmartTagWidget | WBPositionedStatus / WBStatus / WBTag |
| WBIconBox.svg / svgAsset | WBIconBox(child: yourSvgWidget) |
| WBEnvironmentManager / config static singleton | Scoped WBEnvironmentController + immutable WBEnvironment + WBEnvironmentSwitcher in app_tools |
| App/Shorebird combined WBAppVersion | WBAppVersion(source: PackageInfoSource()) in app_tools and independent WBPatchCaption in shorebird |
| WBPoweredBy built-in company/link assumptions | Explicit label + mark + callback/authorized URI adapter in app_tools |
| StyledToast / showToast* globals / manager | WBToastHost + WBToast.show/success/error/info/dismiss; position, duration and custom child supported; host transitionBuilder for custom animation |
| showSheet helpers / HeaderBottomSheet | WBSheets.show; builder owns content, shared helper owns keyboard + safe-area insets |
| validateEmailFormat / free validation functions | WBValidators rules + WBValidationMessages.validator(rule) |
| WBDates / date extensions / DateFormats / getFormatedDate | WBDateFormatter(locale:, timeZone:) methods; explicit patterns and strict parsing |
| getTime / getDurationDays | formatTime / inclusiveDaysBetween with explicit input dates |
| midnight / endOfDay / toApi extensions | Corresponding WBDateFormatter methods with explicit timezone policy |
| implicit today/yesterday helpers | dayLabel(date, reference:) and daysBetween(reference,date) |
| phone string extension | WBPhoneNumber.parse in app_tools |
| Navigator context extensions | Host router APIs; core no longer owns app navigation |
| Debouncer / runDebouncer global timer | WBDebouncer, preserving cancellation/disposal independently per owner |
| HexColor | WBHexColor |

Coherent WB-prefixed content/list helpers remain available. Shared spacing/typography helpers remain library responsibilities; there is no new app networking, authentication or business domain layer.

## Deliberate correctness changes

- `required('0')` is valid; use `nonZero` when a numeric zero must be rejected.
- Numeric validation rejects NaN and infinity. Positive-price validation rejects non-positive values and the existing upper bound (10,000,000 or more).
- `time` validates a real 24-hour HH:mm time, replacing a legacy numeric check. Password/confirmation compare exact strings, retaining whitespace; the host sets password complexity through WBPasswordPolicy.
- Invalid dates no longer silently turn into now, an empty string or an invented duration. `parseStrict` throws FormatException; the caller owns recovery.
- Misleading legacy date patterns (e.g. a numeric "roman" month or an unsupported week-number formatter) are removed, not carried as false promises.
- PIN fields adapt to narrow widths, observe replacement/programmatic controllers and do not dispose caller resources. Obscured input must also obscure native editing semantics.
- Date selection clamps stale selected dates to the configured bounds and checks context after picker return; no per-build controller allocation.
- Empty/data screens do not install a no-op RefreshIndicator. Failed refreshes keep the last content and show a recoverable status.
- Amount display now uses the shared number formatter with the current widget locale, rather than caching the first global locale; unsupported library-message locales load English fallback without blocking the host.
- Each toast host owns cleanup; replacement cancels the earlier timeout. Global contexts, static version caches and optional native dependencies are removed from core.

App localization, backend password rules, authoritative prices, environment reinitialization and session invalidation remain host responsibilities. Complete those app-level migrations before shipping a consuming app.

## Country picker interoperability

country_code_picker 3.4.1 still reads Flutter's old Material inherited types. app_tools contains a private theme/localization scope that bridges only this vendor widget and its captured dialog into the current material_ui host. The adapter supplies explicit semantic colors and translated country resources. Dial codes/search in this international numeric selector are LTR to preserve the leading plus; surrounding form title/errors remain in the host direction. This is not a public compatibility barrel or a dependency of the core. Remove the bridge when the upstream package migrates its inherited APIs, retaining the real-dialog regressions.

## Inherited Arabic-letter policy

The four specialized fields now expose nullable `allowArabicLetters`: omitted/null inherits rather than forcing a local false. Existing explicit true/false overrides retain their meaning. Configure application/screen defaults with `WBInputTheme.allowArabicLetters`; use `config` on core fields or `inputConfig` on phone for a local configuration. The final fallback is still false. If code reads a field's nullable property, resolve it against the parent configuration instead of treating null as an explicit policy. See the complete README example.
