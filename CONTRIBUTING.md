# Contributing

1. Inspect the existing architecture before adding code — mirror the
   `features/english_typing/` folder shape (`data/domain/presentation`)
   for new modules.
2. Don't bypass the domain layer: presentation code depends on the
   abstract repository (`domain/repositories/`), never directly on a
   `*_impl.dart` or SQLite.
3. Keep `core/utils/` logic (e.g. `typing_calculator.dart`) Flutter-free
   and unit tested — it should compile and test without a widget tree.
4. Schema changes go in `core/database/tables/` as a new table file plus
   an additive `if (current < N)` block in `database_helper.dart`. Never
   edit a shipped migration.
5. Run before committing:
   ```bash
   dart format .
   flutter analyze
   flutter test
   ```
6. Update `CHANGELOG.md` under `[Unreleased]` for any user-facing or
   architectural change.
