# questify

Offline-first gamified productivity and habit-tracking app. Complete tasks to earn coins (append-only ledger), spend on real-world rewards.

## Stack

- **Framework:** Flutter, Dart SDK ^3.12.2
- **Local DB:** Drift (SQLite)
- **Architecture:** Clean Architecture + DDD, Repository & Specification patterns
- **State:** Riverpod (raw `flutter_riverpod`, no codegen)
- **i18n:** `slang` + `intl`

## Getting started

```bash
flutter pub get
dart run slang            # generate i18n translations
flutter run
```

See [AGENTS.md](AGENTS.md) for detailed architecture, domain rules, and commands.
