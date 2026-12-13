# questify — AGENTS.md

## Stack
- Flutter 3.50+, Dart SDK ^3.14.0
- Material widgets come from `package:material_ui/material_ui.dart` (the SDK's `package:flutter/material.dart` is deprecated since 3.47 and re-exports the same API)
- Local DB: Drift (SQLite)
- Architecture: Clean Architecture + DDD, Repository, Datasource
- State: Riverpod (raw `flutter_riverpod`, no `riverpod_annotations`/codegen)
- i18n: `slang` (with `intl` for date/number formatting)
- Linting: `package:flutter_lints/flutter.yaml`

## Commands
```bash
flutter pub get
dart analyze                          # prefer over flutter analyze (faster)
flutter test
dart run build_runner build         # after schema/annotation changes; --delete-conflicting-outputs was removed in build_runner 2.17
dart run slang                        # generate i18n translations
```

## Project layout
```
lib/
  main.dart              # App scaffold — entrypoint
  domain/                # Pure Dart. No Drift/Flutter imports.
    entities/            # Task, Reward, LedgerEntry, Completion, UserSettings
    enums/               # TaskType, EntryType, etc...
    ports/               # IdGenerator and other injected ports
    repositories/        # Interfaces only
    services/            # Business logic (pure Dart, repo interfaces as deps)
  data/                  # Drift DB, repository implementations, mappers
  presentation/          # Widgets, riverpod providers
test/
```

## Domain rules

### Economy (append-only ledger)
- `Ledgers` table is **append-only**. Balance = `SUM(final_amount)` across all rows — never store a mutable balance.
- Task base reward: `0 < amount <= 100`.
- Streak multiplier (tiered ladder, matches the UI screens): ×1.0, ×1.1 at 3, ×1.25 at 7, ×1.5 at 14 scheduled completions. Streaks count scheduled occurrences only (see `ScheduleService`); days off never break them.
- Payout: `round(baseCoins * multiplier)`. Store `base_amount`, `applied_multiplier`, `final_amount` on every entry.

### Habits & dates
- Use logical date strings (`YYYY-MM-DD`) for daily tracking, not UTC timestamps (avoids TZ desync across devices).
- Streak freezes: decrement `UserSettings.freezeCharges` on a missed day instead of resetting streak.

## Architectural boundaries

### Domain layer — pure Dart
- Zero dependencies on Drift, Flutter, or any package. Core entities, repo interfaces live here.

### Data layer
- Implement domain repo interfaces with Drift. Use Mappers to convert Drift rows ↔ domain entities.
- Repos use AppDatabase directly (no Datasource layer).
  - Multi-table mutations use coarse-grained repo methods that internally wrap writes in a single Drift transaction.
  - Domain services (pure Dart) contain business logic and call coarse-grained repo methods.

### Presentation layer
- Widgets own UI only. Use Riverpod providers to wire services/repos into controllers. No SQL or Drift types leak into widgets.
- Prefer raw `flutter_riverpod` providers (no codegen annotations).

## Code style
- Omit boilerplate imports unless asked. Output only changed classes/methods unless full context requested.
- 200-char line limit.
- Preserve trailing commas (`dart format` style: trailing commas everywhere).

## i18n
- Use `slang` for string translations. Generate with `dart run slang`.
- Use `intl` (`DateFormat`, `NumberFormat`) for locale-aware formatting.

## Agent interaction
- You are assisting a senior full-stack dev. Be direct, zero filler, no affirmations.
- Prefer code over prose. Bug fixes: one sentence root cause + fix. Ambiguity: one targeted question.
- Do not explain standard libraries or basic concepts. Idiomatic Dart/Drift over verbose safety.
