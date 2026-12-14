# Contributing to UIFlow

Thanks for your interest in improving UIFlow.

1. Fork the repository and create a branch from `main`.
2. Install dependencies: `flutter pub get`.
3. Make your change. Keep public APIs documented with `///` comments and export new public symbols from `lib/uiflow.dart`.
4. Run the checks before opening a pull request:
   ```bash
   flutter analyze
   flutter test
   ```
5. Open a pull request describing what changed and why. For larger changes, please open an issue first to discuss the approach.

Use [conventional commit](https://www.conventionalcommits.org/) style messages where possible (`feat:`, `fix:`, `docs:`).

By contributing you agree that your contributions are licensed under the project's Apache-2.0 license.
