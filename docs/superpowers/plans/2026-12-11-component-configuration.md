# Comprehensive Component Configuration Implementation Plan

> **For agentic workers:** Use executing-plans / dispatching-parallel-agents for independent bounded component domains.

**Goal:** Owner-approved external control of every presentation component, instance → family/component configuration → inherited package configuration → Flutter theme/defaults, with partial nested inheritance.
**Architecture:** Keep WBThemeData and the four named families. Add a typed WBComponentTheme<T> extension point for focused component configuration, including optional adapters without core dependencies. Fields are immutable/nullable and merge field-by-field. WBTheme is an InheritedTheme carrying a resolved configuration, so dialogs/sheets capture it. Sparse WBTokens inherit field-by-field while exposing existing non-null getters/defaults. Stateful data, controllers, validation, destinations and action callbacks remain host-owned.
**Tech Stack:** Flutter 3.50.1 / Dart 3.14, extracted material_ui/cupertino_ui, existing pub workspace; no new dependency.
**Spec:** Owner instruction in this chat 2026-12-11; doc/verification.md configuration review.

## Global constraints
- No publication, push, release, consumer migration or unrelated application edits.
- Preserve current uncommitted refactor and existing behaviors/default visuals unless customization is explicit.
- No mutable global configuration, untyped public maps or core dependency on optional adapters.
- Every config field needs a real consumer; instance overrides win, omitted fields inherit; siblings remain isolated; false/zero/empty values are real overrides.
- Reuse existing components, contracts and Flutter themes. No per-widget state/controller/callback ownership in theme defaults.
- Skills: writing-plans, dispatching-parallel-agents, gait-engineering-audit, ui-ux-craft, verification-before-completion.

## Review focus
- Sparse nested config must retain parent family fields and tokens, including explicit false/zero.
- Dialog/sheet routes must capture scoped config across root Navigator and inherit live theme updates appropriately.
- No default config values may mask Flutter theme unintentionally or make empty config change dimensions.
- Optional packages must extend typed registry without leaking dependencies into core-only consumer.
- Local overrides and inherited config must preserve native lifecycle, semantics, RTL, disabled/busy states and reduced motion.

## Tasks
- [x] Foundation: add typed component extension/merging; implement inherited scope resolution and token/family merge; failing-then-passing tests for nesting/live updates/siblings.
- [x] Buttons and text inputs: complete styles and Flutter fallback; forward through composed controls; coherent shared field-decoration resolver.
- [x] Content/layout/media/feedback: focused typed configs, wire meaningful presentation defaults for all exported components; behavior tests for global/local precedence.
- [x] Dropdown/date/PIN/overlays/view-state: reuse input family, configurable wrapper defaults and custom builders; capture inherited themes on routes; tests including route scope and disabled/required behavior.
- [x] Optional app tools and Shorebird caption: typed independent themes and local forwarding; plugin/source ownership unchanged; package tests.
- [x] Add runnable configuration example + explicit per-component coverage/usage docs, update migration/context.
- [x] Format/analyze; full package regression suites once combined; independent core consumer build; actual rendered EN/AR/light/dark scoped example and meaningful native integration checks. Report limits, keep publication hold.

Verification checkpoint: 273 package unit/widget tests, 22 fresh iOS acceptance cases, Android APK build, release web and independent core consumer. Android runtime was shared with active unrelated acceptance work and was not repeated; documented in doc/verification.md. No publication.
