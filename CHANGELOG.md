# Changelog

All notable changes to this project are documented in this file.

## [Unreleased]

### Added
- **Dashboard shell (navigation rail, module launcher):**
  - `DashboardModule` registry (`features/dashboard/domain/`) — single
    source of truth mapping each of the spec's modules to an id, icon,
    description, and (once implemented) a route.
  - `DashboardNavRail` — persistent left nav; unavailable modules render
    disabled with a "coming soon" badge rather than being hidden.
  - `ModuleLauncherGrid` + `DashboardHomeScreen` — card-grid landing
    page at `/`.
  - `DashboardShell` wraps every route via a single `go_router`
    `ShellRoute`, so the rail persists across navigation instead of
    rebuilding per screen.
  - App now boots into the dashboard home screen; English Typing moved
    to `/english-typing` as the first live module.
  - Unit tests for `DashboardModule.all` data integrity (no duplicate
    ids, availability matches route presence).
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
- No seed data — `paragraphs` table is empty until an import/seeding
  feature is added.
- Hindi Typing, Stenography, Mock Tests, Reports, License Manager, Auto
  Updater, and installers are not yet implemented (they appear disabled
  in the dashboard as "coming soon").
- Widget/integration tests not yet added (unit tests only so far).
