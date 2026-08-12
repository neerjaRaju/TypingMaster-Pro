# Changelog

All notable changes to this project are documented in this file.

## [Unreleased]

### Added
- macOS as a second supported desktop target alongside Windows:
  - CI now builds and uploads artifacts for macOS in addition to
    Windows, and packages both on tagged releases.
  - `docs/macos_setup.md` documenting the required App Sandbox
    entitlements (`files.user-selected.read-write`, `network.client`)
    and CocoaPods/deployment-target notes for once `macos/` is generated
    via `flutter create --platforms=macos .`.
  - Confirmed `lib/` has no Windows-only assumptions — window chrome
    uses `window_manager` (cross-platform); `bitsdojo_window` stays
    listed as an optional Windows/Linux-only dependency, explicitly not
    used in shared code.
- Project scaffold: feature-first Clean Architecture folder structure.
- Core infrastructure: SQLite `DatabaseHelper` with versioned migrations,
  `paragraphs` and `results` tables.
- Material 3 theme (light/dark) with an original color palette.
- go_router route table with the English Typing screen as initial route.
- **English Typing module (first full vertical slice):**
  - Pure `TypingCalculator` engine (gross/net WPM, CPM, accuracy) with
    unit tests.
  - `TypingRepository` domain interface + SQLite-backed implementation.
  - `TypingSessionNotifier` (Riverpod `StateNotifier`) driving live
    session state from keystroke input.
  - `EnglishTypingScreen` with live stats bar and character-level
    correctness highlighting.
- CI: GitHub Actions workflow (analyze, format check, unit tests,
  Windows release build, tagged-release artifact upload).
- `analysis_options.yaml`, `.gitignore`, `README.md`.

### Known gaps (tracked for follow-up)
- Dashboard/navigation shell not yet built; app currently boots straight
  into English Typing.
- No seed data — `paragraphs` table is empty until an import/seeding
  feature is added.
- Hindi Typing, Stenography, Mock Tests, Reports, License Manager, Auto
  Updater, and Windows installer are not yet implemented.
- Widget/integration tests not yet added (unit tests only so far).
