# Contributing to uiflow

Thanks for helping improve uiflow. This guide covers the practical steps for getting a change merged.

## Setup

1. Install Flutter. CI uses Flutter `3.38.5`; anything older than Flutter `3.35` / Dart `3.9` cannot resolve the current dependencies (see "Known issues" in the README).
2. Fork and clone the repository, then install dependencies:

   ```bash
   git clone https://github.com/<your-user>/uiflow.git
   cd uiflow
   flutter pub get
   ```

3. Run the example app to see the components:

   ```bash
   cd example
   flutter run
   ```

## Branch naming

Create a branch from `main` using one of these prefixes:

| Prefix | Use for |
| --- | --- |
| `feat/` | New widgets, helpers or options |
| `fix/` | Bug fixes |
| `docs/` | README, examples, doc comments |
| `test/` | Tests only |
| `chore/` | Tooling, CI, dependency updates |

Example: `fix/currency-formatter-scaling`.

## Before opening a pull request

Run the same checks CI runs, from the repository root:

```bash
flutter analyze
flutter test
cd example && flutter test
```

All three must pass. `flutter analyze` must report no issues.

## Guidelines

- Export new public API from `lib/uiflow.dart` and add a `///` doc comment.
- Pure logic (validators, formatters, extensions) needs unit tests in `test/`.
- New widgets should appear in `example/lib/main.dart` so they can be seen and tried.
- Keep dependencies minimal; explain any new package in the pull request.
- Add a line to `CHANGELOG.md` for user-visible changes.

## Pull request checklist

- [ ] Branch name follows the convention above
- [ ] `flutter analyze` reports no issues
- [ ] `flutter test` passes in the root and in `example/`
- [ ] New or changed behaviour is covered by tests
- [ ] Public API changes are documented (doc comments, README, CHANGELOG)
- [ ] Example app updated if a widget was added or changed

## Reporting bugs and requesting features

Use the issue templates under [Issues](https://github.com/Syf-Almjd/uiflow/issues/new/choose). For bugs, include your `flutter --version` output and a minimal code sample.
