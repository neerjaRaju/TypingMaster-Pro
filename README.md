# TypingMaster Pro

A Windows & macOS desktop typing & stenography training application
built with Flutter, following Clean Architecture / MVVM with Riverpod.

> **Status:** early scaffold. English Typing is the first fully wired
> vertical slice (data → domain → presentation). Remaining modules from
> the spec (Hindi Typing, Stenography, Mock Tests, Reports, License
> Manager, Auto Updater, Installer) are not yet implemented — see
> [Roadmap](#roadmap).

## Architecture

Feature-first Clean Architecture:

```
lib/
  core/                 # Shared infrastructure — no feature imports here
    constants/
    database/            # SQLite connection + versioned schema (tables/)
    di/                   # Root Riverpod providers
    router/               # go_router route table
    theme/                # Material 3 theme + color tokens
    utils/                # Pure logic (e.g. typing_calculator.dart)
  features/
    dashboard/
      domain/               # DashboardModule registry (id, icon, route, availability)
      presentation/         # Nav rail, launcher grid, shell, home screen
    english_typing/
      data/                # Models + repository implementation (SQLite)
      domain/              # Repository interface (abstraction boundary)
      presentation/        # Riverpod providers, screens, widgets
```

Each feature owns its full stack (data/domain/presentation) and depends
on `core/` — never the other way around. New modules should mirror the
`english_typing/` folder shape.

Navigation is a single `ShellRoute` (`core/router/app_router.dart`)
wrapping every screen in `DashboardShell`, which renders the persistent
nav rail. To add a module: build its feature folder, register its route
in `AppRouter`, then add one entry to `DashboardModule.all`
(`features/dashboard/domain/dashboard_module.dart`) — it'll appear in
both the rail and the home-screen launcher grid automatically. Until
that entry gets a `route`, it renders disabled with a "coming soon"
badge instead of being hidden, so the full planned module list is
always visible.

## Getting started

Requires the Flutter stable channel with desktop support enabled for
your platform.

**Windows:**
```bash
flutter config --enable-windows-desktop
flutter pub get
flutter run -d windows
```

**macOS:**
```bash
flutter config --enable-macos-desktop
flutter pub get
flutter run -d macos
```

> First time targeting macOS on this checkout? The native `macos/`
> runner isn't checked in yet — run `flutter create --platforms=macos .`
> once, then apply the entitlements/config in
> [`docs/macos_setup.md`](docs/macos_setup.md) before building.

Run tests (platform-independent):

```bash
flutter test
```

CI builds and uploads artifacts for both Windows and macOS on every
push, and packages both as release assets on tagged releases (see
`.github/workflows/ci.yml`).

## Database

SQLite via `package:sqlite3`, opened once in `main.dart` and injected
through `databaseHelperProvider`. Schema is versioned with
`PRAGMA user_version`; see `lib/core/database/database_helper.dart` for
the migration pattern — add new tables as an additive
`if (current < N)` block rather than editing existing ones.

## Typing engine

`lib/core/utils/typing_calculator.dart` is a pure, Flutter-free module
computing gross/net WPM, CPM, and accuracy from raw keystroke counters.
It's unit tested in isolation (`test/core/utils/typing_calculator_test.dart`)
and reused by every typing-based module (English now; Hindi, stenography,
and mock tests to follow) so speed/accuracy math stays consistent across
the app.

## Roadmap

See `CHANGELOG.md` for what's shipped. Planned next, in dependency order:

1. Hindi Typing (Unicode Mangal → Remington/KrutiDev/Inscript layouts)
2. Reports & Analytics (fl_chart + PDF export)
3. Mock Tests (configurable exam presets)
4. Stenography (audio dictation)
5. License Manager, Auto Updater, Windows/macOS installers

## Platform notes

- Window sizing/showing uses `window_manager`, which has first-class
  support on both Windows and macOS — avoid adding `bitsdojo_window`
  calls to shared code (it's Windows/Linux only); gate any use behind
  `Platform.isWindows`.
- macOS needs explicit sandbox entitlements for file import/export and
  networking — see [`docs/macos_setup.md`](docs/macos_setup.md).
- `sqlite3_flutter_libs` and `path_provider` resolve correctly on both
  platforms with no extra config beyond `flutter pub get`.

## Contributing

See `CONTRIBUTING.md`.
