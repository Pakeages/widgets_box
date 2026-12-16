# Widgets Box — Project Context

## Project map and authoritative references

- Canonical repository: https://github.com/Pakeages/widgets_box . Local root: `/Users/abdelrahman/code/companies/packages/widgets_box`.
- Pub workspace: `packages/widgets_box` (UI core), `packages/widgets_box_app_tools` (optional platform adapters), `packages/widgets_box_shorebird` (read-only patch adapter), core example/gallery, isolated consumer fixture.
- Approved design: [doc/architecture-proposal.md](doc/architecture-proposal.md); execution/checkpoints: [docs/superpowers/plans/2026-12-11-widgets-box-v1.md](docs/superpowers/plans/2026-12-11-widgets-box-v1.md); API mapping: [doc/migration.md](doc/migration.md).

## Durable decisions/preferences and their reasons

- Owner 2026-12-12: Arabic-letter policy must be configurable globally, per screen and per field with sparse inheritance. API: nullable `WBInputTheme.allowArabicLetters`; nullable direct properties. Precedence: direct > local input config (phone: inputConfig) > inherited input family > false. Generic Arabic text entry and caller-owned values/formatters remain unaffected. Documentation: README Arabic-letter input policy and doc/configuration.md. Main delivery authorized; package/store/OTA publication remains prohibited.

- Owner follow-up 2026-12-11: block Arabic letters in email, phone, password and confirmation input. The shared input-edit guard rejects mixed committed edits rather than silently shortening credentials; ordinary Arabic text and digits stay unaffected. Per-instance allowArabicLetters supports intentional Unicode/legacy credentials; initial/controller values remain caller-owned.

- Owner 2026-12-11: breaking compatibility allowed, clean extensible structure prioritized; then approved detailed three-package design and explicitly authorized implementation, preserving capabilities and tests, WITHOUT publication.
- Legacy aliases/global manager/toast contexts/navigation facade removed. Consuming-app migration is separately scoped and not performed.
- Minimums match verified installed toolchain: Flutter 3.50.1 / Dart 3.14.0. Explicit binary `/Users/abdelrahman/development/flutter-3.50.1/bin/flutter`; default PATH Flutter 3.47.7 is older and cannot resolve this workspace.
- Use maintained extracted material_ui/cupertino_ui entrypoints; verify optional vendor widgets against their theme/localization contracts.

## Unresolved work and next checks

- 2026-12-16: [viewport regression](packages/widgets_box/test/foundation/viewport_test.dart) verifies axis, orientation, tablet threshold and keyboard dependencies. With Flutter 3.50.1, 345 tests, workspace analysis/format, release web gallery and isolated consumer passed locally. No physical-device performance measurement. The change is in unpublished 1.0.0 only. Keep publication and migration holds.

- 2026-12-12 actual interactive-demo native QA verified: shared Pixel2 Android13/API33 and iPad iOS27 each passed EN/light +AR/dark application → screen → application again (18 field-mode states/platform), native input and real OS clipboard/Paste, controller/text preservation and radius/border inheritance. Corrected QA-helper clipped-edge focus/toolbar preparation; no public policy behavior change. 13 focused widget tests, analyzer and 206-file formatting pass. Reports/screens/reproduction and fidelity limits: doc/verification.md#native-interactive-input-demo--2026-12-12. Interrupted Android transport run superseded by completed exit0 rerun. Main delivery authorized; publication hold unchanged.

- 2026-12-12 runnable policy example: complete two-screen README code plus shared interactive `example/lib/gallery/input_policy_demo.dart`, reachable in Configuration and via `flutter run -t lib/input_policy_example.dart` from the example directory. Selected scope toggles preserve entered text; phone radius8 override keeps inherited borderWidth1.5/policy. Default system text scaling is preserved; explicit preview scale remains optional. Local evidence: 12 focused gallery/example tests, clean analyzer/204-file formatting, standalone release web build, compiler-checked README, 4 headless Chrome locale/theme/width cases with inspected screenshots. See doc/verification.md#runnable-input-policy-example--2026-12-12. Main delivery authorized, publication hold unchanged.

- 2026-12-12 inherited policy implementation verified: core53 + phone10 policy tests, core15 + optional8 configuration regressions, clean analyzer/201-file formatting and compiler-checked README example. Native configuration suite passes on Pixel 2 Android13/API33 and shared iPad iOS27: four field journeys × six policy states per device, with native keyboard-recipient input and real clipboard/Paste. First iOS report transport stalled; clean task-only restart passed with exit0 and complete report. Evidence/reproduction: doc/verification.md#inherited-arabic-letter-policy--2026-12-12 and doc/verification/input-configuration/. No package/store/OTA publication.

- Owner 2026-12-11 explicitly approved comprehensive component configuration, per-instance > focused/family > inherited package > Flutter theme/defaults, partial local inheritance, tests and example, without publication. Implementation now covers named families + typed focused/optional extension registry, captured route scopes and a runnable Configuration gallery. See `doc/configuration.md`; completion evidence: 273 unit/widget tests, 22 native iOS acceptance cases, Android debug build, release web and independent core consumer passed; see `doc/verification.md`. Android runtime was occupied by separate QA, so its earlier 21-case run is historical, not a fresh config acceptance claim.

- Approved local implementation complete; see [doc/verification.md](doc/verification.md) for coverage and evidence, [doc/migration.md](doc/migration.md) for breaking API mapping.
- Historical pre-configuration native checkpoint, owner-authorized without publication. Completed: 21/21 acceptance scenarios on shared Pixel 2 API33 and 21/21 on shared iPad Pro iOS27. Evidence: `doc/verification/native/`; native logs: `/tmp/widgets-box-native-20261211/`. iPhone was occupied by unrelated QA and was not part of the completed run.
- Next separately scoped work is consumer migration or publication ONLY if the owner requests it. External Git consumers need the documented core dependency override until package-registry versions exist.
- Private phone vendor theme/localization bridge is required by country_code_picker 3.4.1. Its numeric selector stays LTR with translated country names, while main field labels/errors remain ambient. Remove the bridge only after upstream migration and rerun real-dialog tests.
- Baseline b63e6c5. Owner 2026-12-11 authorized committing/pushing the completed restructuring/configuration and full README example to GitHub main; package/store/OTA publication remains prohibited. Preexisting example changes saved before migration in `/tmp/widgets-box-refactor-20261211/original`; generated changes from current dependencies reviewed, old example lock superseded by shared workspace lock.
- 2026-12-11 GitHub API verified old abdelrahmanghanem/ui_widgets and canonical Pakeages/widgets_box resolve to the same repository ID 1002318942. Origin now uses git@github.com:Pakeages/widgets_box.git; default branch main.

## Verification/publication limits

- 2026-12-12: native Arabic-letter policy verified in 8 scenarios per platform on shared Pixel 2 Android 13/API33 and shared iPad iOS27 (16 total), using actual native keyboard recipients and OS clipboard/Paste. Includes individual letters, mixed edits, positive controls and revealed passwords; not physical keyboard taps or third-party IME certification. No further package guard defect found; only debug example-host probes/tests added. Reproduce and evidence: `doc/verification.md#native-arabic-input-policy--2026-12-12`, `doc/verification/input-policy/`. Fresh targeted regressions: core22 + phone2; workspace analysis/199-file formatting clean. Owner authorized main delivery; package/store/OTA hold remains.

- 2026-12-11 local evidence: **297 distinct unit/widget tests pass** (core107 + app_tools38 + Shorebird6 + gallery146); Arabic input policy tests also pass as 22 targeted headless-Chrome executions (not additional distinct cases), clean workspace analyzer, 198 formatted Dart files unchanged, clean diff whitespace check.
- Release web gallery and independently resolved/analyzed/compiled core-only consumer passed. Core tests run with TZ=America/New_York. Test each owning package so Flutter includes dependency assets.
- Actual headless Chrome previews inspected in EN/AR, light/dark, narrow/enlarged, error/loading, opened sheet/input and country dialog; no app console/page errors observed in checked flows. Only task-owned processes/profiles used.
- Native debug builds and real metadata/cache/sandbox file/SVG/Lottie/URI failure handling passed on emulator/simulator; see verification report. Example toolchain migrated to current Flutter template and iOS15/UIScene. Physical devices and installed Shorebird-engine patches remain unverified. GitHub Quality run 48883046443 completed successfully for main commit 9479068; input-policy follow-up uses the same Quality workflow; check the latest main run for its exact commit status. Native toast visibility uses a test-only longer theme duration to tolerate host scheduling stalls; expiration/disposal remain covered by widget tests. No performance claim. Documentation distinguishes representative accessibility checks from complete certification.
- Owner 2026-12-11 authorized Git delivery of this reviewed tree to main, including the complete README example. Delivery evidence is the main branch history; publication remains a separate explicit owner action. No package publication, store/OTA release or consuming-app migration is authorized. Latest configuration API and scope/snapshot rules: `doc/configuration.md`. Explicit publication hold persists.

## Historical sources when useful

- Earlier README/CHANGELOG test claims are historical. Use doc/verification.md and current final logs for implementation evidence.
