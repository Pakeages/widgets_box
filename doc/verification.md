# Widgets Box 1.0 — local verification

Date: 2026-12-11. Scope: approved three-package restructuring, intentionally breaking API, no publication. Baseline commit: `b63e6c5260062123573c254e2992e0988f91b327` (0.2.2). Initial checkpoints below were local and uncommitted. The owner subsequently authorized Git delivery to main; see the delivery checkpoint at the end. No consuming app was migrated.

## Result — original restructure checkpoint, before configuration follow-up

**210 distinct tests passed** under Flutter 3.50.1 / Dart 3.14.0. Counts below are disjoint final package runs; targeted runs and the historical baseline are not added again.

| Owning package | Final tests | Evidence |
| --- | ---: | --- |
| widgets_box | 36 | `/tmp/widgets-box-refactor-20261211/verified-core-final.log`; `TZ=America/New_York` |
| widgets_box_app_tools | 28 | `/tmp/widgets-box-refactor-20261211/verified-app-tools.log` |
| widgets_box_shorebird | 4 | `/tmp/widgets-box-refactor-20261211/verified-shorebird.log` |
| widgets_box/example | 142 | `/tmp/widgets-box-refactor-20261211/verified-gallery.log`; includes migrated regression tests, gallery journey and 4 accessibility checks |

- Workspace `flutter analyze --no-pub`: **No issues found**, `final-analyze.log`.
- `dart format --output=none --set-exit-if-changed packages integration_test`: **129 files, 0 changes**. `git diff --check`: clean.
- Gallery `flutter build web --release --no-pub`: passed, `verified-release.log`.
- `python3 tool/verify_core_consumer.py --flutter /Users/abdelrahman/development/flutter-3.50.1/bin/flutter --output /tmp/widgets-box-refactor-20261211/core-consumer`: separate dependency resolution, analysis and release web compilation passed, `verified-isolation.log`.
- Independent consumer rejects leakage of Shorebird, app metadata, cached images, country/phone integration, SVG/Lottie, URL launching, optional packages and smart_localize. Root workspace resolution alone was not used as proof of isolation.
- All original 15 regression test files retained and migrated, under `packages/widgets_box/example/test/regression`; stronger validation assertions replace type-only assertions. A shared test source avoids duplicate metadata fakes.

## Coverage and important corrections

| Area / invariant | Status and evidence | Limits |
| --- | --- | --- |
| Package direction / curated exports | Verified local source review + independent consumer build | Registry packages are not published |
| Native input ownership | Verified replacement/programmatic controllers/focus, disposal, clipboard, visibility toggling, input options | Native focus/entry exercised on emulator/simulator; real IME/autocorrection not certified |
| PIN privacy, required dropdown | Confirmed old behavior failures; regressions now green | No native screen reader session |
| State loading/empty/error/retry/refresh | Verified pointer/focus/semantics exclusions, retained content and child State across refresh; explicit scrolling contract | Host API/state-management wiring remains external |
| Skeleton theme and reduced motion | Confirmed default old-theme white bones; explicit semantic effect colors and static SolidColorEffect with reduced motion verified | Preview uses safe synthetic display content only |
| Validation and formatting | Verified exact rules, finite numbers, strict parsing, explicit locale/reference/timezone, DST calendar math; amount follows widget locale | No host money or authentication rules invented |
| Localization | EN/AR resources and overrides verified; other host locales load English message fallback without delegate warnings | No translated resource claim beyond EN/AR |
| Environment transitions | Verified failed persistence retains original, shared lock covers post-commit callback/reentrant calls, unmount error guard | Callback failure after commit retains selected target; host owns recovery of arbitrary effects |
| Country picker | Real dialog opens/searches/selects/reopens/dismisses in EN/AR dark; dial and option contrast measured >=4.5:1; signed codes/search LTR with surrounding labels/errors ambient RTL | Private vendor-theme bridge required until upstream adopts extracted Material inherited types |
| Toast lifecycle / button state | Replacement/disposal timers, unique button semantics and busy normal/gradient indicator contrast >=3:1 verified | No performance or conversion claim |
| App metadata and patch source | Injection/error/disposal/source replacement tested; web metadata displayed in gallery | Native installed metadata and unavailable standard-Flutter patch fallback verified below; installed Shorebird-engine patch not exercised |
| Media / attribution | Raster/SVG/file dispatch, fallbacks, caller identity/action, reduced-motion animation adapter tested | Loopback native downloads/disk cache/sandbox file/SVG/Lottie verified below; external TLS and hardware file permissions not exercised |
| Accessibility | Flutter text-contrast and iOS 44px target guideline tests on representative component gallery in EN/AR and both themes passed | This is representative coverage, not certification of every arbitrary customization |

## Rendered local evidence

Actual Flutter gallery rendered using task-owned headless Chrome profiles, not reconstructed HTML. Inspected EN/AR, labelled light/dark, 390px mobile, 320px with 1.6 text scale, content/error/loading, optional tools, open sheet and entered email. Country dialog was opened/searched separately. No app page/console errors were observed in these checked flows. Flutter hot restarts/recompiles were executed on the task's web-server session; DevTools client-disconnect diagnostics are not app exceptions.

Images in [verification/](verification/) are **local development previews**, not deployed or store evidence. Larger/enlarged views intentionally scroll; screenshots are not shrunk to hide content.

## Review and remaining verification boundaries

Independent source review covered ownership/lifecycle, state retention, contracts, dependency direction and failure paths. Its confirmed P2 findings (PIN obscuring, required dropdown, environment callback concurrency, busy gradient indicator visibility) were fixed with failing-then-passing regressions. Browser inspection additionally caught duplicate button roles and vendor theme/dial direction issues; those were corrected and rechecked. No P1/P2 remains open within that reviewed scope.

Native Android/iOS debug builds and representative real plugin execution on emulator/simulator are covered below. Physical devices, actual installed Shorebird-engine updates, remote CI and package-registry publication were **not run**. The workflow is configured but has no remote run evidence and no publishing job. No full performance/security certification is claimed.

Preexisting example generated edits were snapshotted before migration. Native generated plugin changes from dependency updates were inspected (new JNI registration and removal of obsolete path-provider registration); user source was preserved. The old example lock is replaced by the shared workspace lock; the original remains in the task snapshot outside the repo.

## Reproduction

Run `flutter pub get`, then formatting and analysis from the workspace root. Run each test suite from its owning package, not the plain workspace root, to include flags and shader assets. Use the explicitly installed 3.50.1 SDK if PATH points to 3.47.7. See the root README and `.github/workflows/quality.yml` for commands.

## Android and iOS follow-up — 2026-12-11

Owner explicitly requested native testing without publication. The same 21 acceptance cases run on each platform; reruns and setup/teardown are not counted as extra test cases.

| Platform | Target / result | Acceptance evidence |
| --- | --- | --- |
| Android | Shared Pixel_2_API_33, API 33, emulator-5554 — **21/21 passed** | `/tmp/widgets-box-native-20261211/android-confirmed.log`; screenshots/JSON in `verification/native/android/` |
| iOS | Shared iPad Pro 13-inch M5, iOS 27.0 — **21/21 passed** | `/tmp/widgets-box-native-20261211/ios-confirmed.log`; screenshots/JSON in `verification/native/ios/` |

The shared iPhone was occupied by concurrent unrelated QA; it was not used for the completed native acceptance run. These are local debug emulator/simulator checks, not physical-device, release-signing or store evidence.

Coverage: actual gallery email/password reveal/PIN/toast; opened sheets with focused text entry and platform confirmation; loading/empty/error/retry/retained failed-refresh content; real country dialog search/select in EN/AR and light/dark; date and dropdown selection; environment switching; subtree restart; enlarged Arabic controls; installed package/version/build from PackageInfo; safe unavailable patch fallback on standard Flutter; native attribution failure callback for an unregistered URI.

Media uses an app-local loopback HTTP server and real native plugins. Tests decode a valid raster, clear Flutter memory caches, remount and assert the server request count remains exactly one (native disk cache reused), load a sandbox file, network SVG and a parsed non-null Lottie composition. JSON records actual metadata and cache request count. No external service or successful external app launch is required.

Initial runs exposed test-harness assumptions, not a confirmed library regression: country vendor search uses the legacy Material TextField type, so the finder targets shared EditableText; Android URL launcher throws ACTIVITY_NOT_FOUND where iOS returns false, so the test exercises WBPoweredBy's existing error callback for either native outcome. First Android disk-cache initialization exceeded the original short polling budget under host load; native I/O has a bounded 45-second allowance. Taps wait for reachable hit targets after scrolling/viewport changes. A host scheduling stall also expired a default-duration toast before its assertion; native tests extend toast duration to two minutes through the public theme (test-only), while the existing widget tests cover expiration/disposal timers. No library behavior was weakened to pass.

The legacy example Android Gradle 8.12 configuration failed Flutter's minimum-version check. Updated the example to the installed Flutter 3.50.1 template: Gradle 9.5.0, AGP 9.3.1, Kotlin 2.4.20, Java 17. Flutter migrated the iOS example to deployment target 15 and UIScene/implicit-engine plugin registration. Both native debug builds succeed without bypass flags. No global SDK preferences, unrelated apps, app identifiers or release signing identities were changed.

Final workspace analysis and formatting: `/tmp/widgets-box-native-20261211/workspace-analyze.log` (no issues), `format-final.log` (134 files, zero changes). The original 210 unit/widget regressions were rerun successfully: `unit-core.log` (36), `unit-app-tools.log` (28), `unit-shorebird.log` (4), `unit-gallery.log` (142). No performance claim is made from debug emulator timing.

Limits: native entry is automated through Flutter's text-input test API; this does not certify real keyboard autocorrect/composition, VoiceOver/TalkBack, hardware file permissions, all OS versions or physical devices. App-surface screenshots may exclude the OS keyboard. Shorebird-engine patch discovery needs an existing authorized Shorebird build; this standard Flutter example deliberately remains standard Flutter. No commit, push, registry publication, store upload or OTA action occurred.

## Configuration follow-up — source review, 2026-12-11

Owner asked about controlling the package and its components from the consuming app. This is a source review of the existing API, not new runtime verification or a claim that every component has centralized settings.

| Responsibility | Current control | Remaining gap |
| --- | --- | --- |
| Foundation | WBThemeData in Flutter ThemeExtension, scoped WBTheme, local properties, WBTokens | Scoped WBTheme currently replaces the whole configuration; it does not merge omitted fields from its parent (documented existing behavior) |
| Buttons | WBButtonTheme dimensions/padding/disabled label; local colors/variants/gradient; icon/social compose WBButton | Complete state styles, elevation and progress appearance are not exposed centrally |
| Text inputs | WBInputTheme dimensions/decoration; per-instance InputDecoration and WBInputOptions | Dropdown does not consume WBInputTheme; date field uses tokens but not the full input family; phone delegates to WBTextField but does not forward a local decoration/options API |
| Cards | WBCardTheme padding/radius/color/border/shadow, local properties | Shared root radius/card-padding tokens are not consistently used; media-image radius is computed independently |
| Toasts | WBToastTheme and per-call duration/position/child | Existing scoped host and disposal contract must remain preserved |
| Overlays | Sheet arguments, Flutter themes, platform-adaptive dialogs | Sheet wrapper uses explicit radius/padding/header/handle defaults; no WB sheet/dialog family settings |
| Other display/media/state components | Flutter color/text themes plus constructor properties/builders vary by component | No universal WB settings covering status colors, badge geometry, avatar dimensions and all loading/error/empty defaults |

Conclusion: a foundation for external customization exists, but comprehensive central control is incomplete. The next implementation should extend the approved typed-family architecture, with an explicit per-property precedence contract and documented replace-versus-inherit scope behavior. Cover widget override, family setting, scope inheritance, Flutter theme fallback, live theme updates and unaffected siblings with behavior tests; include a consumer example. Avoid a global mutable singleton or an untyped catch-all map. Do not claim completion from the presence of a config class alone. No product code changed in this review; publication hold remains.

## Comprehensive configuration completion — 2026-12-11

Owner approved implementation after the configuration source review above. That review is historical; its central-control gaps are now implemented. Public API/usage and per-component coverage: [configuration.md](configuration.md). The runnable gallery has a Configuration tab in EN/AR.

**Final disjoint unit/widget package runs: 273 passing**: core85, app_tools36, Shorebird6, gallery146. Evidence: `/tmp/widgets-box-config-20261211/verified-{core,app-tools,shorebird,gallery}.log`. Core runs use TZ=America/New_York. These replace earlier checkpoint counts for the current tree; targeted reruns are not added again.

Configuration coverage includes sparse native/token/family inheritance, explicit false/zero, independent siblings, constant-child parent updates, scopes above MaterialApp, nested focused theme merges, optional types without core dependency leakage, local/variant/state-wise ButtonStyle precedence, partial native TextStyle/InputDecoration styles, dropdown/date family controls, native PIN ownership/privacy, global state presentation hooks, placeholder/fallback slots, scoped route capture and per-invocation toast style. The four example journey tests verify live parent radius changes, an unchanged local radius and actually opened/closed scoped sheets in EN/AR and light/dark.

Confirmed review findings were fixed with regressions: Flutter ButtonStyle.merge's fallback direction for non-state fields; partial text style erasure; disabled colors overwritten by an unrelated enabled override; built-in family dimensions masking package/Flutter settings; native sizing flags reset by synthetic field composition; a scope above MaterialApp missing its extension. Defaults are now sparse rather than silently applying a fixed package width/height/radius. Existing component fallbacks and native minimum sizing remain available. Exact precedence is documented in configuration.md.

- Workspace analysis: no issues (`analyze-verified.log`). Formatting: 194 Dart files, zero changes (`format-verified.log`). `git diff --check` clean.
- Fresh release gallery web build passed (`web-build-verified.log`). Core-only consumer separately resolved/analyzed/compiled without optional dependencies (`core-isolation-verified.log`). The isolated consumer was rechecked against the final scope inheritance implementation; no optional dependency was added.
- Actual headless Chrome EN/light, AR/dark, enlarged AR 1.6 and opened inherited-section sheets inspected; no app page/console errors (`visual-verified.log`, `browser-errors.json`). Retained current evidence in `verification/configuration/`. Screenshots are local rendered previews; content naturally scrolls.
- Fresh iOS simulator run passed all **22 acceptance cases**, including the new native configuration/inherited-sheet/entry scenario (`ios-acceptance.log`); existing metadata, cache, file, SVG/Lottie, country search and URI failure checks remain included. Shared iPad Pro iOS27, not a physical device.
- Fresh Android debug APK build passed (`android-build.log`). Android runtime was occupied by separate Kease acceptance work at the native-test checkpoint, so this follow-up does not claim a new Android acceptance execution. The earlier 21-case Android baseline above predates configuration changes. No other worker/device session was interrupted.

Limits: arbitrary caller customizations are not accessibility certification; platform-native Cupertino shell properties stay adaptive (use its custom builder to replace); native country vendor searchDecoration is atomic; controllers/data/actions/validation/URI/source/network ownership remains local. Route custom-theme capture and toast invocation config are snapshots, not a promise that an already-open modal tracks later scope edits. Actual installed Shorebird-engine patch, physical devices, remote CI and publication remain unverified. No push, registry/store publication, OTA or consuming-app migration occurred.

## Git delivery checkpoint — 2026-12-11

Owner authorized the complete README example and all completed refactor/configuration changes to GitHub main, while explicitly holding package publication. Canonical origin was verified against repository ID 1002318942 (the old address redirects to Pakeages/widgets_box). Remote main matched baseline b63e6c5 before delivery; no concurrent remote changes required integration.

Fresh pre-delivery package suites pass: 273 total (85 core, 36 app_tools, 6 Shorebird, 146 gallery), logs `/tmp/widgets-box-delivery-20261211/`. The full README main.dart block was extracted and independently analyzed with no issues. No source behavior changed in this documentation follow-up. Reviewed the full tracked candidate set for accidental build outputs/forbidden credential filenames and embedded key/token patterns; none found. Quality workflow contains only resolution, formatting, analysis, tests and builds, with read-only repository permissions and no publication step.

The main branch history and GitHub commit are the delivery record. Earlier statements about no push describe their historical checkpoint, not a publication authorization. A source push does not publish a registry package, store binary or OTA patch.

## Arabic-letter input edits and CI follow-up

Owner clarified that email, phone, password and confirmation inputs must block Arabic letters. LTR direction and keyboard type were not proof of filtering. Shared WBNoArabicLettersFormatter now rejects committed edits containing Arabic-script letters/marks, including extended/presentation/mathematical Arabic and mixed clipboard paste. It is applied after caller formatters to the four semantic inputs; ordinary text and country search remain unchanged. Arabic-Indic digits and other scripts remain allowed by this specific rule. Hosts still own semantic validation.

Mixed edits roll back rather than silently shortening a password/email. Active IME composition is preserved until commit; rollback sanitizes only the uncommitted composing range and retains pre-existing committed/controller text. No controller mutation occurs on mount. Explicit allowArabicLetters supports intentional Unicode/legacy credential workflows. Existing controller, focus, obscuring and native options remain intact.

Evidence: tests first failed for the missing guard (core-red.log), then passed; an additional failing regression caught rewriting prepopulated Unicode text during rollback (credential-preservation-red.log), which was corrected. Final fresh owning-package suites: **297 pass** (107 core +38 app_tools +6 Shorebird +146 gallery), `/tmp/widgets-box-input-policy-20261211/final-{core,app-tools,shorebird,gallery}.log`. The 22 policy cases also pass in headless Chrome (`web-final.log`); those are repeated platform executions, not 22 additional distinct cases. Clipboard paste uses the actual EditableText paste path with a test clipboard channel. The web harness emitted a lifecycle channel startup warning after successful tests; no test failure was hidden. Analyzer clean, 198 files format-clean; no dependency changes.

GitHub Quality run [48883046443](https://github.com/Pakeages/widgets_box/actions/runs/48883046443) completed successfully for the original main commit 9479068, including tests, gallery build and isolated core-only consumer. Input-policy changes are delivered as a follow-up commit on main and tracked through the same workflow. No registry publication, release, OTA or native-device session is authorized by this follow-up.

## Native Arabic-input policy — 2026-12-12

The owner explicitly requested Android/iOS runtime verification and delivery of corrections to main, with package publication still prohibited. The package guard from `eb7486f` needed no further production change. This follow-up adds a reproducible native integration suite and debug-only example-host input probes.

| Device | Runtime | Policy scenarios | Evidence |
| --- | --- | ---: | --- |
| Shared Pixel 2 / `Pixel_2_API_33` | Android 13, API 33 | 8/8 passed | [Android results](verification/input-policy/android.json) |
| Shared iPad Pro 13-inch (M5) | iPadOS / iOS simulator 27.0 | 8/8 passed | [iOS results](verification/input-policy/ios.json) |

Each platform runs email, phone, password and confirmation in EN/light and AR/dark. For each field the suite checks accepted Latin/digit input, rejected individual `ع ر ب ي` characters, rejected mixed replacement, rejected mixed native-clipboard paste without shortening the original, and accepted native-clipboard paste as a positive control. Password and confirmation additionally retain the guard after revealing the text. Callback assertions reject Arabic propagation where the component exposes a change callback. Clipboard content is restored only if it still equals this test's own fixture; no previous clipboard content is recorded.

The keyboard-entry checks call the focused native keyboard recipient: UIKit `UIKeyInput.insertText` (including secure recipients) and Android `InputConnection.commitText`. They traverse the real platform text-input plugin; they do not use `tester.enterText`, mock `TextInputClient` messages, or assign controller text. Only selection is set to exercise whole-value replacement. Pasting uses the OS clipboard and the field's actual adaptive Paste toolbar. These are local native integration checks, **not physical keyboard taps, third-party keyboard/composition/autocorrection certification, physical-device tests, or store evidence**. Active IME composition has separate formatter unit coverage.

Initial automation failures were test-host limitations: iOS accessibility value assignment returned success without changing Flutter text, detected by the positive control; UIKit secure inputs have a different recipient class. The checked-in probes use the native keyboard recipient directly and include secure fields. The probes exist only in the example: iOS compiles them under DEBUG (explicitly enabled in Debug.xcconfig), Android registers the channel only for a debuggable host. Nothing is added to the public package runtime. The earlier Android accessibility run also passed 8 scenarios; that overlapping run is not added to the final 16-scenario count.

Reproduce from `packages/widgets_box/example`, with a free shared device already available (do not interrupt another app's session):

```sh
WIDGETS_BOX_QA_OUTPUT=/tmp/widgets-box-input-android flutter drive --no-pub \
  --driver=test_driver/native_driver.dart \
  --target=integration_test/native_input_policy_test.dart -d emulator-5554
WIDGETS_BOX_QA_OUTPUT=/tmp/widgets-box-input-ios flutter drive --no-pub \
  --driver=test_driver/native_driver.dart \
  --target=integration_test/native_input_policy_test.dart \
  -d ED13655B-0B51-4582-AD63-3EAD73542D79
```

Use the documented Flutter 3.50.1 SDK and run workspace `flutter pub get` first if dependencies are not resolved. No accessibility helper installation, idb, keyboard-layout changes, external services or publication is required. The existing driver saves screenshots plus `native-results.json`; retained screenshots in [input-policy](verification/input-policy/) are actual local app-surface captures of synthetic QA values, after the permitted paste. They support the assertion reports and may exclude the OS keyboard.

Fresh targeted regressions: 22 core input/formatter cases + 2 optional phone cases passed. Workspace analyzer: no issues. Formatter: 199 Dart files, zero changes. Logs: `/tmp/widgets-box-native-policy-20261212/{ios-final,android-final,core-regression,phone-regression,analyze-native,format-final}.log`. Ubuntu Quality runs analysis, unit/widget tests and web/isolation builds; it does not run simulators. No package, store, OTA publication or consuming-app migration occurred.

## Inherited Arabic-letter policy — 2026-12-12

The owner requested global/screen/field control and main delivery without publication. `WBInputTheme.allowArabicLetters` is nullable and participates in constructor, merge, copyWith and equality/notification. The four specialized fields resolve direct property > local config (phone: inputConfig) > inherited input family > false through one shared options helper. Generic text fields and explicit caller formatters remain unaffected; existing controller values are not rewritten. Complete usage: [README](../README.md#arabic-letter-input-policy), [configuration](configuration.md#arabic-letter-policy).

Fresh local tests passed: 53 core input/formatter cases, 10 optional phone cases, 15 core theme/input configuration cases and 8 optional configuration cases. Coverage includes both boolean directions at every level, omitted values inheriting through partial scopes/configs, independent sibling scopes, live constant-child parent changes, unchanged existing text, caller formatters, accepted/rejected typing and clipboard paste. The tests first reproduced failed inheritance before the shared resolution change (`red-behavior.log`). MaterialApp theme-change tests settle Flutter's normal theme animation before checking the changed policy.

| Native device | Complete field journeys | Verified policy states | Evidence |
| --- | ---: | ---: | --- |
| Shared Pixel 2, Android13/API33 | 4/4 | 24/24 | [Android report](verification/input-configuration/android.json) |
| Shared iPad Pro, iOS27 simulator | 4/4 | 24/24 | [iOS report](verification/input-configuration/ios.json) |

Each field exercises default blocking, inherited global allowance, screen blocking, local config allowance, direct blocking over allowed parents and direct allowance over blocked parents. Every state has native input and real clipboard/Paste positive and negative controls. This is the same native keyboard-recipient mechanism described above, not physical keyboard taps or third-party IME certification. Representative screenshots in [input-configuration](verification/input-configuration/) are actual QA app-surface captures with synthetic values after permitted paste; reports contain the behavior assertions. Existing default-policy tests share the extracted native action helpers.

Reproduce using the preceding native drive commands with target `integration_test/native_input_configuration_test.dart` and a fresh `WIDGETS_BOX_QA_OUTPUT` directory. The first iOS attempt displayed “Test finished” but its VM-service/report connection stopped responding; it is not counted as passing. A clean restart of only the task's driver/app session passed with exit0 and all 24 report entries. No shared simulator was created, reset or replaced, and unrelated apps/sessions were preserved.

Workspace analysis: no issues. Formatter: 201 files, zero changes. `git diff --check`: clean. The complete policy example extracted from README was analyzed by Dart with no issues. Focused independent source review found no blocking issue. Logs and full captures: `/tmp/widgets-box-policy-config-20261212/` (`core-tests`, `phone-tests`, `theme-tests`, `optional-config-tests`, `analyze`, `format`, `readme-example`, `android`, `ios`). GitHub Quality verifies the full unit/widget suite and web/isolated-consumer builds for the delivered main commit; native results above are local evidence. No package, store or OTA publication occurred.

## Runnable input-policy example — 2026-12-12

The owner requested the complete preceding two-screen example in README and the runnable package example. README now includes `ExampleApp`, `DefaultScreen` and `ArabicAllowedScreen`, with application/screen/field settings and explicit priority/inheritance explanation. The interactive implementation is shared between the Configuration gallery and `lib/input_policy_example.dart`; there is no second copy of its behavior.

Run from `packages/widgets_box/example`: `flutter run -t lib/input_policy_example.dart`. Or launch the existing gallery and open **Configuration / الإعدادات → Arabic-letter policy / سياسة الحروف العربية**. The two selector buttons switch between inherited application blocking and a screen allowing Arabic. Email/phone inherit; password has a direct opposite override; only phone radius changes to 8 on the allowed screen, retaining inherited border width 1.5. Field State/text stays mounted when switching; scope changes govern subsequent edits.

- **12 focused widget tests pass:** 7 new example cases + 4 existing configuration gallery cases + 1 existing gallery journey. Covers entry-point reachability, typing, mocked-platform clipboard paste, both boolean directions, unchanged controllers/text, rendered radius/border inheritance, EN/AR × light/dark, narrow AR320 × 640 with 1.6 scaling, and default system text scaling.
- Source review found the initial standalone preview overwrote system scaling with 1. The regression first reproduced 10 rather than 14 logical pixels at platform scale1.4; the app now preserves the system scaler unless an explicit preview override is supplied. The regression and complete target set pass.
- Complete README sample extracted and Dart-analyzed: no issues. Workspace analyzer: no issues. Formatter: 204 files, zero changes; diff whitespace check clean.
- `flutter build web --release --no-pub -t lib/input_policy_example.dart` passed. Actual headless Chrome release previews checked EN/light desktop1000 × 900, AR/light390 × 844, AR/dark390 × 844 and AR/dark320 × 640 at scale1.6. Both selector states were opened through real browser clicks; browser page/console errors were empty. Enlarged Arabic wraps and scrolls naturally to the remaining fields and explanation. Representative subtitle foreground/background pixels in the light screenshot measured about5.67:1; this is a scoped check, not complete accessibility certification.

A separate headless Chromium input smoke also passed both screen modes for email, phone and password: accepted Latin positive controls, rejected mixed Arabic edits on blocked fields and accepted Arabic on allowed fields. It uses Chromium input events and native input selection, without assigning DOM/controller text; [typing report](verification/input-example/browser-typing.json). This supplements the widget tests, not native-device keyboard certification.

[Browser report and actual screenshots](verification/input-example/) are local example evidence, with empty/synthetic form content; they are not deployed application or fresh Android/iOS UI proof. The earlier native policy checks above remain separate historical evidence: public package behavior is unchanged in this follow-up. Widget clipboard tests use a test platform handler. Logs/full captures: `/tmp/widgets-box-policy-demo-20261212/` (`tests.log`, `readme-check.log`, `scale-red.log`, `analyze.log`, `format.log`, `web-build.log`, `browser.log`). GitHub Quality verifies the delivered main tree. No package/store/OTA publication or unrelated application migration occurred.


## Native interactive input demo — 2026-12-12

This follow-up drives the actual `InputPolicyExampleApp` and its two selector buttons, rather than a substitute input fixture. Each device runs two journeys: EN/light and AR/dark. Each journey visits application → screen → application again, checking email, phone and password at every step. The application blocks Arabic in email/phone while the password explicitly allows it; the allowed-screen mode reverses these policies through inheritance and a direct password override.

The assertions cover individual Arabic letters, mixed native replacements, real OS clipboard data and tapping the adaptive Paste action, plus permitted native input and permitted paste positive controls. Switching scopes preserves controller identity and committed text, including Arabic already entered. All three fields retain inherited radius12/borderWidth1.5, except the screen's phone radius8 override. Password visibility is toggled through its real control and survives the switches. Missed hit-test gestures are fatal.

The native input mechanism invokes Android's InputConnection or iOS's UIKeyInput recipient through the existing debug-only host channel. These are emulator/simulator results, not physical keyboard taps, physical-device coverage or third-party IME certification. Paste uses the real OS clipboard and adaptive menu action. The helper explicitly reopens the toolbar after preparing a full selection; this verifies Paste behavior, not that a long press alone opens the toolbar.

A repeat-paste positive control exposed a QA-helper defect: scrolling an editable to the clipped viewport edge could miss its hit target and lose focus. Selection preparation could also hide the toolbar during caret scrolling. The helper now centers the input, settles scrolling with bounded waits, verifies focus and opens the real toolbar after selection preparation. A reduced-viewport regression failed before this correction and passes afterwards. No package input-policy behavior change was required. The focused widget set passes 13 tests, including this helper regression; its mocked platform clipboard is separate from the native clipboard evidence.

Reproduce from `packages/widgets_box/example`, using the documented Flutter3.50.1 SDK and an existing device ID:

```sh
WIDGETS_BOX_QA_OUTPUT=/tmp/widgets-box-demo-qa flutter drive \
  --driver=test_driver/native_driver.dart \
  --target=integration_test/native_input_demo_test.dart -d <device-id> --no-pub
```

The driver writes `native-results.json` and six real app-surface screenshots per device. Reports count 18 field/mode states per platform (2 journeys ×3 modes ×3 fields), not 18 independent test cases. Synthetic QA values only are retained. Ubuntu Quality runs analysis, unit/widget tests and compilation; native tests require the local shared devices. No package, store or OTA publication is authorized.

| Device | Journeys | Field/mode states | Final assertion report |
| --- | ---: | ---: | --- |
| Shared Pixel2, Android13/API33 | 2/2 | 18/18 | [Android](verification/native-input-demo/android.json) |
| Shared iPad Pro, iOS27 simulator | 2/2 | 18/18 | [iOS](verification/native-input-demo/ios.json) |

Both final drivers exited0. Actual screenshots are retained beside the reports in [native-input-demo](verification/native-input-demo/). One intermediate Android run lost its VM service because another task restarted the shared emulator; it is not counted as passing. Android was rerun after that task completed, without interrupting it or creating a device. Final logs/full captures: `/tmp/widgets-box-demo-native-20261212/{android-complete,ios-verified}` and matching `.log` files. Workspace analyzer found no issues; formatting checked206 files with zero changes; diff whitespace check passed. Focused source review found no blocking issue. GitHub Quality is checked separately for the delivered commit.
