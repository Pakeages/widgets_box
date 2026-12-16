## 1.0.0 — local development (unpublished)

Initial version in the restructured workspace. See the root CHANGELOG and doc/migration.md for changes and migration. No registry publication performed.

- Block Arabic-script letters in committed email/password/confirmation/phone edits as applicable, with whole-edit rejection, IME-safe handling and per-instance allowArabicLetters opt-out. Ordinary Arabic text and caller-owned credentials/controllers remain unchanged.
- Scope viewport extensions to orientation, size or the requested axis so keyboard-only changes leave those consumers alone. Public getters and the 600dp breakpoint are unchanged.
