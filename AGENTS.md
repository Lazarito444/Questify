# questify — AGENTS.md

## Stack
- Flutter (Material Design), Dart SDK ^3.12.2
- Local DB: Drift (SQLite)
- Architecture: Clean Architecture + DDD, Usecases, Repository, Datasource, & Specification patterns
- State: Riverpod (raw `flutter_riverpod`, no `riverpod_annotations`/codegen)
- i18n: `slang` (with `intl` for date/number formatting)
- Linting: `package:flutter_lints/flutter.yaml`

## Commands
```bash
flutter pub get
dart analyze                          # prefer over flutter analyze (faster)
flutter test
dart run build_runner build --delete-conflicting-outputs  # after adding freezed/json_serializable etc.
dart run slang                        # generate i18n translations
```

## Project layout
```
lib/
  main.dart              # App scaffold — entrypoint
  domain/                # Pure Dart. No Drift/Flutter imports.
    entities/            # Task, Reward, LedgerEntry
    repositories/        # Interfaces only
    specifications/      # Encapsulated query/filter business rules
    usecases/            # Interactors orchestrating business logic
  data/                  # Drift DB, repository implementations, datasources, mappers
    datasources/         # Remote/local datasource implementations
  presentation/          # Widgets, state management controllers
test/
```

## Domain rules

### Economy (append-only ledger)
- `Ledgers` table is **append-only**. Balance = `SUM(final_amount)` across all rows — never store a mutable balance.
- Task base reward: `0 < amount <= 100`.
- Streak multiplier: `min(1.5, 1.0 + (streak * (0.5 / 30)))`. Caps at 1.5x at 30 days.
- Payout: `round(baseCoins * multiplier)`. Store `base_amount`, `applied_multiplier`, `final_amount` on every entry.

### Habits & dates
- Use logical date strings (`YYYY-MM-DD`) for daily tracking, not UTC timestamps (avoids TZ desync across devices).
- Streak freezes: decrement `UserSettings.freezeCharges` on a missed day instead of resetting streak.

## Architectural boundaries

### Domain layer — pure Dart
- Zero dependencies on Drift, Flutter, or any package. Core entities, repo interfaces, usecases, and specs live here.

### Data layer
- Implement domain repo interfaces with Drift. Use Mappers to convert Drift rows ↔ domain entities.
- Datasources abstract raw DB/API access; repos compose them.
- Multi-table mutations (e.g. complete habit + mint coins) must be a single Drift transaction.

### Presentation layer
- Widgets own UI only. Use Riverpod providers to wire usecases/repos into controllers. No SQL or Drift types leak into widgets.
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
