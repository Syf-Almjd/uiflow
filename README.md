<h1 align="center">UIFlow</h1>

<p align="center">
  <img src="assets/logo.png" alt="UIFlow logo" width="220">
</p>

<p align="center">
  <b>A Flutter UI toolkit for rapid app development: themes, dialogs, animations, form validators, input formatters and extensions in one import.</b>
</p>

<p align="center">
  <a href="https://pub.dev/packages/uiflow"><img src="https://img.shields.io/pub/v/uiflow?logo=dart&label=pub.dev" alt="pub version"></a>
  <a href="https://pub.dev/packages/uiflow/score"><img src="https://img.shields.io/pub/points/uiflow?logo=dart&label=pub%20points" alt="pub points"></a>
  <img src="https://img.shields.io/badge/Flutter-%3E%3D3.22-02569B?logo=flutter&logoColor=white" alt="Flutter >=3.22">
  <img src="https://img.shields.io/badge/Dart-%3E%3D3.4-0175C2?logo=dart&logoColor=white" alt="Dart >=3.4">
  <a href="LICENSE"><img src="https://img.shields.io/github/license/Syf-Almjd/uiflow" alt="License"></a>
  <img src="https://img.shields.io/github/last-commit/Syf-Almjd/uiflow" alt="Last commit">
  <a href="https://github.com/Syf-Almjd/uiflow/stargazers"><img src="https://img.shields.io/github/stars/Syf-Almjd/uiflow?style=flat&logo=github" alt="Stars"></a>
</p>

---

## What it is

`uiflow` is a published Flutter package ([pub.dev/packages/uiflow](https://pub.dev/packages/uiflow)) that bundles the UI building blocks most apps rewrite on every project: a light/dark theme, text styles and colors, responsive sizing helpers, dialogs, badges/chips/cards/avatars, entrance animations, a set of `FormField` validators, `TextInputFormatter`s, and handy `String` / `DateTime` / `List` / `BuildContext` / number extensions.

Everything is exported from a single entry point, `package:uiflow/uiflow.dart`.

## Features

| Area | What you get |
| --- | --- |
| **Theming** | `getApplicationTheme()` and `getDarkApplicationTheme()`, `AppColors` palette, `AppFontSize` / `AppFontWeight`, and text-style helpers (`getRegularStyle`, `getBoldStyle`, ...) |
| **Responsive helpers** | `getWidth`, `getHeight`, `getCube` (percent of screen), `padBox`, `DeviceType` enum |
| **Buttons and inputs** | `textFieldA`, `buttonA`, `loadButton` (button that swaps to a loader while busy), `MultipleItemSelect` (single or multi select grid) |
| **Dialogs** | `AppDialogs`: confirmation (with danger mode), info, error, success, text input with validator, selection, custom dialog, bottom sheet |
| **Advanced widgets** | `AppBadge` (+ `AppBadge.count`), `AppChip`, `AppCard`, `AppAvatar`, `AppDivider`, `AppEmptyState`, `AppProgress` |
| **Animations** | `AnimatedFadeIn`, `AnimatedSlideIn`, `AnimatedScaleIn`, `StaggeredListAnimation`, `ShimmerLoading`, plus `AppAnimations` transition builders |
| **Forms** | `AppValidators` (email, password rules, phone, required, min/max length, numeric, URL, credit card (Luhn), date, age, username, password match, `combine`) and `AppFormatters` (phone, credit card, currency, date, expiry date, SSN, upper/lower/capitalize, digits/letters/alphanumeric only) |
| **Extensions** | `StringExtensions`, `DateTimeExtensions`, `ListExtensions`, `BuildContextExtensions`, `IntExtensions`, `DoubleExtensions` |
| **Misc utilities** | `showToast` (via `flutter_icon_snackbar`), `loadingAnimation`, `openUrl`, `validateForm`, `generateCode`, `assetToUint8List` |

Platforms declared in the package manifest: Android, iOS, Linux, macOS, Windows, Web.

## Installation

```yaml
dependencies:
  uiflow: ^2.5.0
```

```bash
flutter pub get
```

Requires Dart `>=3.4.0 <4.0.0` and Flutter `>=3.22.0`.

## Quick start

```dart
import 'package:flutter/material.dart';
import 'package:uiflow/uiflow.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: getApplicationTheme(),
      darkTheme: getDarkApplicationTheme(),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Welcome',
              style: getBoldStyle(
                color: AppColors.darkColor,
                fontSize: AppFontSize.s20,
              ),
            ),
            SizedBox(height: getHeight(3, context)),
            AppBadge.count(count: 5),
            AppEmptyState(
              icon: Icons.inbox,
              title: 'Nothing here yet',
            ),
          ],
        ),
      ),
    );
  }
}
```

### Forms: validators and formatters

```dart
TextFormField(
  validator: AppValidators.email,
  decoration: const InputDecoration(labelText: 'Email'),
);

TextFormField(
  validator: AppValidators.combine([
    (v) => AppValidators.required(v, fieldName: 'Username'),
    (v) => AppValidators.minLength(v, 3, fieldName: 'Username'),
    AppValidators.username,
  ]),
);

TextField(
  inputFormatters: [AppFormatters.creditCard()],
  keyboardType: TextInputType.number,
);
```

### Dialogs

```dart
final confirmed = await AppDialogs.showConfirmation(
  context,
  title: 'Delete item?',
  message: 'This cannot be undone.',
  isDangerous: true,
);
```

### Extensions

```dart
'hello world'.capitalizeWords();   // Hello World
DateTime.now().timeAgo;            // "just now"
1234.5.toCurrency();               // "$1,234.50"
context.screenWidth;               // BuildContext extension
```

More recipes (validation, animations, dialogs, advanced widgets) are in [ADVANCED_EXAMPLES.md](ADVANCED_EXAMPLES.md). A runnable showcase app lives in [`example/`](example/).

## API overview

| Symbol | Kind | Purpose |
| --- | --- | --- |
| `getApplicationTheme()` / `getDarkApplicationTheme()` | function | Ready-made light and dark `ThemeData` |
| `getRegularStyle`, `getLightStyle`, `getMediumStyle`, `getSemiBoldStyle`, `getBoldStyle` | function | `TextStyle` with a required `color` and optional `fontSize` |
| `AppColors`, `AppFontSize`, `AppFontWeight`, `AppSize`, `AppPadding`, `AppMargin` | constants | Design tokens |
| `getWidth(percent, context)` / `getHeight(percent, context)` | function | Percent of screen size as `double` |
| `loadButton(...)` | function | Filled button that swaps to a loading animation while `isLoading` is true |
| `showToast(text, type, context)` | function | Snackbar with icon (`SnackBarType` from `flutter_icon_snackbar`) |
| `AppDialogs.showConfirmation / showInfo / showError / showSuccess / showInput / showCustom / showBottomSheet` | static methods | Dialog helpers |
| `AppValidators.*` | static methods | `String? Function(String?)` validators for `FormField` |
| `AppFormatters.*` | static methods | `TextInputFormatter` factories |
| `MultipleItemSelect` | widget | Selectable item grid (`name`, `multiSelection`, `itemPerRow`, `onTap`) |
| `AnimatedFadeIn`, `AnimatedSlideIn`, `AnimatedScaleIn`, `StaggeredListAnimation`, `ShimmerLoading` | widgets | Entrance and loading animations |

Full API reference is generated on [pub.dev](https://pub.dev/documentation/uiflow/latest/).

## Architecture

The package is a single barrel library (`lib/uiflow.dart`) that re-exports the `components` (widgets), `config/themes` (theme manager) and `config/utils` (managers and styles) layers. A small federated-plugin shell (`uiflow_platform_interface`, `uiflow_method_channel`, `uiflow_web`) provides a `getPlatformVersion()` channel.

```mermaid
flowchart TD
    App["Your Flutter app"] -->|"import package:uiflow/uiflow.dart"| Barrel["lib/uiflow.dart (barrel exports)"]

    subgraph Components["lib/src/components"]
        Widgets["Buttons, inputs, MultipleItemSelect"]
        Adv["AppBadge, AppChip, AppCard, AppAvatar, AppProgress"]
        Anim["Animations and ShimmerLoading"]
        Dlg["AppDialogs"]
        Resp["Responsive helpers"]
    end

    subgraph Config["lib/src/config"]
        Theme["themes: ThemeData light and dark"]
        Styles["styles: AppColors, fonts, text styles"]
        Managers["managers: validators, formatters, extensions, constants"]
    end

    Barrel --> Components
    Barrel --> Config
    Barrel --> Platform["uiflow_platform_interface"]
    Platform --> MC["MethodChannel (native)"]
    Platform --> Web["uiflow_web"]
    Components --> Styles
    Theme --> Styles
```

### Project structure

```text
uiflow/
├── lib/
│   ├── uiflow.dart                  # public barrel
│   ├── uiflow_platform_interface.dart
│   ├── uiflow_method_channel.dart
│   ├── uiflow_web.dart
│   └── src/
│       ├── components/              # widgets, dialogs, animations, responsive helpers
│       └── config/
│           ├── themes/              # theme_manager.dart
│           └── utils/
│               ├── managers/        # validators, formatters, extensions, constants, enums
│               └── styles/          # colors, fonts, text styles
├── example/                         # showcase app
├── test/                            # unit tests
├── assets/                          # package assets (logo)
├── ADVANCED_EXAMPLES.md
└── CHANGELOG.md
```

## Tech stack

| Layer | Technology |
| --- | --- |
| Language / framework | Dart, Flutter (plugin package) |
| Dependencies | `url_launcher`, `loading_animation_widget`, `flutter_icon_snackbar`, `google_fonts`, `hexcolor`, `web` |
| Tooling | `flutter_lints`, `flutter_test`, `integration_test` |

## Development

```bash
git clone https://github.com/Syf-Almjd/uiflow.git
cd uiflow
flutter pub get
flutter test          # package tests
cd example && flutter run
```

## Status

Published and versioned on pub.dev (current: 2.5.0, see [CHANGELOG.md](CHANGELOG.md)). Some defaults (for example certain constants and asset paths in `AppConstants` / `AppAssets`) come from the app this toolkit was extracted from and are meant to be overridden or ignored in your own app.

## Contributing

Issues and pull requests are welcome via [GitHub Issues](https://github.com/Syf-Almjd/uiflow/issues). Fork, create a branch, run `flutter analyze` and `flutter test`, then open a pull request.

## License

Apache License 2.0. See [LICENSE](LICENSE).

## More projects

- [Ravel](https://github.com/Syf-Almjd/Ravel): zero-trust security gateway for LLM agents
- [agentic-clean-coded](https://github.com/Syf-Almjd/agentic-clean-coded): template where people and AI agents ship together
- [flutter_clean_coded](https://github.com/Syf-Almjd/flutter_clean_coded): feature-first Clean Architecture starter
- [dart_secure](https://github.com/Syf-Almjd/dart_secure): Flutter security toolkit on pub.dev

## Author

**Saif Almajd** - full-stack, Flutter and AI engineer.
[GitHub](https://github.com/Syf-Almjd) | [LinkedIn](https://www.linkedin.com/in/saif-almajd/) | [pub.dev publisher](https://pub.dev/publishers/saifalmajd.blogspot.com/packages)
