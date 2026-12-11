# Widgets Box v1 Implementation Plan

> Agentic workers: use executing-plans task by task; independently scoped integration and pure-contract tasks may run concurrently under dispatching-parallel-agents.

**Goal:** Implement the approved three-package architecture, preserve capabilities, remove legacy aliases, verify locally without publishing.
**Architecture:** Core Flutter UI and pure contracts; optional app tools; independent Shorebird adapter. Curated exports and scoped state with no app DI/navigation policy.
**Tech stack:** Flutter 3.50.1 / Dart 3.14.0 installed SDK, pub workspace, Flutter tests.
**Spec:** doc/architecture-proposal.md (owner approved detailed architecture on 2026-12-11).

## Global constraints
- Breaking compatibility approved; no legacy aliases. Preserve real capabilities with documented replacements.
- No pushes, publication, consuming-app edits or paid actions. Work locally on main per supplied owner rules.
- Preserve preexisting generated example changes and lockfile; move with example and retain original copy outside repo before regeneration.
- Read-only consumer context does not authorize migrations. No app-only splash/store-gate additions to this package task.
- Use explicit SDK /Users/abdelrahman/development/flutter-3.50.1/bin/flutter; initial PATH command mixed SDK with cached package_config. Same baseline with explicit SDK: 137 tests pass.

## Review focus
- Controller/focus replacement and ownership after rebuild/dispose; test in input task.
- Refresh failure retains content, retries, skeleton blocks interaction; test in states task.
- Environment persistence failures/concurrent switching/release guard; test in integrations task.
- Unsupported localization and UTC/DST calendar boundaries; test in pure-contract task.
- Optional native dependencies must not leak to a core-only consumer; verify independent fixture dependency resolution and web compilation.

## Task 1 — Workspace and foundation
- [x] Move core lib/tests/assets/example into packages/widgets_box; root pubspec workspace, package manifests and curated exports. Preserve original example artifacts in /tmp/widgets-box-refactor-20261211.
- [x] Implement WBThemeData/WBTheme, WBTokens and named family configuration using existing coherent config code; test instance > family > tokens > Flutter theme behavior.
- [x] Verify pub get and targeted foundation tests; checkpoint evidence here.

## Task 2 — Pure contracts and view states
- [x] Write failing validation/localization/date/state tests before new behavior.
- [x] Implement foundation/localization, validation, formatting, states with explicit signatures recorded in public exports. Keep existing capability via updated tests, not type-only assertions.
- [x] Cover required vs zero, phone/password policies, finite numbers, parsing failures, injected date reference/locale, error/retry and refresh content.
- [x] Run targeted tests with SDK and record results.

## Task 3 — UI families
- [x] Move coherent content/list widgets into component families; replace inheritance-heavy buttons and field factories with composition.
- [x] Add input lifecycle, LTR input/RTL error, focus, clipboard, duplicate-submit, sheet inset and toast teardown regression tests and see failures.
- [x] Implement media via provider/child injection; adapters preserve cached/svg/Lottie/phone capabilities.
- [x] Migrate existing tests to new public API, retaining behavior assertions. No deletion of tests; remove unsupported old API assumptions by replacement assertions.
- [x] Format/analyze and targeted tests.

## Task 4 — Optional tools
- [x] Separate scoped environment controller, restart, app metadata source/UI and optional integrations into app_tools; Shorebird read-only patch source/caption in its own package.
- [x] Test persistence and async failure/disposal, independent instances, repeated reads, adapter absence. Run package-specific tests.

## Task 5 — Gallery, CI, migration, verification
- [x] Gallery in real Flutter for Arabic/English, light/dark, states and interactions; runtime screenshots and accessibility checks.
- [x] Update README/CHANGELOG, migration map, CI format/analyze/package tests/web build and isolated core fixture.
- [x] Whole workspace format/analyze and complete suite once after integration. Compile gallery and core fixture; inspect actual rendered screenshots. Dry-run publish checks only if appropriate; never publish.
- [x] Review final diff and dependency direction; fresh independent review then address findings and affected regression checks. Update PROJECT_CONTEXT checkpoint.

## Execution ledger
- 2026-12-11 Baseline: explicit SDK full existing suite -> 137 passing. Initial PATH SDK run failed due to cached package config from another SDK; tooling mismatch identified, not package failure.
- Ruling: work in existing main checkout, preserving preexisting changes — explicit supplied work-on-main preference and no publication scope.

## Final execution record — 2026-12-11
- Tasks 1–5 completed locally. No commits/push/publication; owner requested no publication.
- Ruling: root is a Pub workspace; preserved old regression files move into gallery test harness because they intentionally exercise all three packages. Owning-package execution is required for asset bundles.
- Ruling: use verified current SDK/extracted Material entrypoints; private app_tools bridge scopes old inherited types required by country_code_picker. Numeric picker/search LTR; surrounding app form remains locale-directed.
- Ruling: global locale caches/clock fallback and misleading date patterns are removed; host locale/reference/policy is explicit. Library fallback messages load for unsupported host locales.
- Ruling: arbitrary host side effects cannot be rolled back; failed environment post-commit callback retains committed target and error.
- Final distinct suites: 36 core (DST TZ), 28 app_tools, 4 Shorebird, 142 gallery = 210 passing. Analyzer and formatting clean.
- Gallery release and isolated core consumer release web builds pass. Actual headless EN/AR/light/dark/narrow/enlarged/open-dialog renders inspected. Native runtime and remote CI not verified.
- Independent review findings fixed with regressions; no reviewed P1/P2 left open. Final evidence/remaining boundaries: doc/verification.md.
