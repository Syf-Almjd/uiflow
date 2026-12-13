<p align="center">
  <img src="assets/logo.png" alt="uiflow logo" width="240">
</p>

<h1 align="center">uiflow</h1>

<p align="center">
  Ready-made Flutter widgets, form validators, input formatters, dialogs and extensions, so you can build common app screens without rewriting the same helpers in every project.
</p>

<p align="center">
  <a href="https://pub.dev/packages/uiflow"><img src="https://img.shields.io/pub/v/uiflow?label=pub.dev&logo=dart" alt="pub.dev version"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-Apache%202.0-blue" alt="License: Apache 2.0"></a>
  <a href="https://github.com/Syf-Almjd/uiflow/actions/workflows/ci.yml"><img src="https://github.com/Syf-Almjd/uiflow/actions/workflows/ci.yml/badge.svg" alt="CI"></a>
</p>

---

## Contents

- [What problem it solves](#what-problem-it-solves)
- [Features](#features)
- [Quick start](#quick-start)
- [Usage](#usage)
- [Example app](#example-app)
- [Architecture](#architecture)
- [Tech stack](#tech-stack)
- [Project structure](#project-structure)
- [Development](#development)
- [Testing](#testing)
- [Security considerations](#security-considerations)
- [Limitations and known issues](#limitations-and-known-issues)
- [Contributing](#contributing)
- [License](#license)

## What problem it solves

Most Flutter apps need the same building blocks: a theme, form validation, phone and card input masks, confirmation dialogs, badges, avatars, empty states, entrance animations, and small helpers for strings, dates and lists. `uiflow` bundles these into one package behind a single import, so they can be dropped into a new project instead of being copied between codebases.

```dart
import 'package:uiflow/uiflow.dart';
```

The package is published on [pub.dev](https://pub.dev/packages/uiflow) (current version `2.5.0`).

## Features

### Implemented

Everything below is exported from `package:uiflow/uiflow.dart` and exists in `lib/src/`.

| Area | API | Source |
| --- | --- | --- |
| Theming | `getApplicationTheme()`, `getDarkApplicationTheme()` | `config/themes/theme_manager.dart` |
| Design tokens | `AppColors`, `AppFontSize`, `AppFontWeight`, `AppPadding`, `AppMargin`, `AppSize` | `config/utils/styles/`, `config/utils/managers/app_values.dart` |
| Text styles | `getRegularStyle`, `getLightStyle`, `getMediumStyle`, `getSemiBoldStyle`, `getBoldStyle`; Google Fonts helpers `fontAlmarai`, `fontLobster`, `fontElMessiri`, `fontPoppins` | `config/utils/styles/app_textstyles.dart`, `components/fonts.dart` |
| Form validation | `AppValidators`: `email`, `password` (configurable rules), `phone`, `required`, `minLength`, `maxLength`, `numeric`, `url`, `creditCard` (Luhn check), `date`, `age`, `passwordMatch`, `username`, `combine` | `config/utils/managers/app_validators.dart` |
| Input formatters | `AppFormatters`: `phone`, `creditCard`, `currency`, `date`, `expiryDate`, `ssn`, `uppercase`, `lowercase`, `capitalize`, `digitsOnly`, `lettersOnly`, `alphanumeric` | `config/utils/managers/app_formatters.dart` |
| Dialogs | `AppDialogs`: `showConfirmation`, `showInfo`, `showError`, `showSuccess`, `showInput`, `showSelection`, `showBottomSheet`, `showCustom` | `components/dialogs.dart` |
| Widgets | `AppBadge` (+ `AppBadge.count`), `AppChip`, `AppCard`, `AppAvatar`, `AppDivider`, `AppEmptyState`, `AppProgress`, `MultipleItemSelect` | `components/advanced_widgets.dart`, `components/multiple_item_select.dart` |
| Buttons and inputs | `textFieldA`, `buttonA`, `loadButton` (swaps to a loader while `isLoading` is true) | `components/buttons.dart` |
| Animations | `AppAnimations` (slide, fade, scale, rotate, combined transitions), `AnimatedFadeIn`, `AnimatedSlideIn`, `AnimatedScaleIn`, `StaggeredListAnimation`, `ShimmerLoading` | `components/animations.dart` |
| Loading and feedback | `loadingAnimation`, `getSkeletonLoading`, `showToast` | `components/loading.dart`, `components/toast_show.dart` |
| Layout helpers | `getWidth`, `getHeight`, `getCube`, `padBox` (percentage-of-screen sizing) | `components/reposnsiveness.dart` |
| Display helpers | `itemsList`, `rowHomeItems`, `columnHomeItems`, `socialMediaItem`, `simpleCard`, `logoContainer`, `previewBase64Image`, `previewProductImage`, `buildProductDetails`, `socialMediaItems`, `chooseFile` | `components/widgets_display.dart`, `components/images_preview.dart` |
| Extensions | `String` (capitalize, truncate, slug, masking, validation getters, `toColor`), `DateTime` (`timeAgo`, `formattedDate`, `formattedTime`, day helpers), `List` (`chunk`, `unique`, `getOrNull`, `shuffled`), `BuildContext` (screen size, theme, `push`/`pop`, `showSnackBar`), `int`/`double` (`toCurrency`, `ordinal`, `dateMonthName`) | `config/utils/managers/app_extensions.dart` |
| General utilities | `generateCode`, `validateForm`, `openUrl`, `assetToUint8List`, `getDateTimeToDay` | `components/general.dart` |

### Planned / experimental

There is no published roadmap in this repository. The following parts exist but should be treated as scaffolding rather than finished features:

- **Platform channel.** `Uiflow().getPlatformVersion()` and the native Android, iOS, macOS, Linux, Windows and web classes are the default Flutter plugin template. None of the UI features above depend on native code.
- **App-specific leftovers.** `AppConstants`, `AppAssets` and `AppEnums` contain values from an earlier app (see [Known issues](#limitations-and-known-issues)).
- The previous README carried a "WIP" status badge; the package should be considered pre-1.0 in spirit even though it is versioned `2.5.0`.

## Quick start

### Prerequisites

| Requirement | Declared in `pubspec.yaml` | Actually needed today |
| --- | --- | --- |
| Flutter | `>=3.22.0` | `>=3.35.0` (required by `google_fonts ^8.1.0`) |
| Dart | `>=3.4.0 <4.0.0` | `^3.9.0` (required by `google_fonts ^8.1.0`) |

The difference is explained under [Known issues](#limitations-and-known-issues). CI runs on Flutter `3.38.5`.

### Install

```yaml
dependencies:
  uiflow: ^2.5.0
```

```bash
flutter pub get
```

## Usage

The snippets below use only the public API and are taken from, or match, the code in [`example/lib/main.dart`](example/lib/main.dart).

### Theme

```dart
MaterialApp(
  theme: getApplicationTheme(),
  darkTheme: getDarkApplicationTheme(),
  home: const HomeScreen(),
);
```

### Validated, formatted form fields

```dart
final formKey = GlobalKey<FormState>();

Form(
  key: formKey,
  child: Column(
    children: [
      TextFormField(
        keyboardType: TextInputType.phone,
        inputFormatters: [AppFormatters.phone()], // (555) 123-4567
        validator: AppValidators.phone,
      ),
      TextFormField(
        keyboardType: TextInputType.number,
        inputFormatters: [AppFormatters.creditCard()], // 4111 1111 1111 1111
        validator: AppValidators.creditCard, // Luhn check
      ),
      TextFormField(
        obscureText: true,
        validator: (value) => AppValidators.password(
          value,
          minLength: 10,
          requireSpecialChar: true,
        ),
      ),
      TextFormField(
        validator: AppValidators.combine([
          (v) => AppValidators.required(v, fieldName: 'Username'),
          AppValidators.username,
        ]),
      ),
    ],
  ),
);
```

### Loading button

```dart
loadButton(
  context: context,
  buttonText: 'Submit',
  isLoading: _isLoading,
  onPressed: () async {
    if (formKey.currentState?.validate() ?? false) {
      setState(() => _isLoading = true);
      await submit();
      setState(() => _isLoading = false);
    }
  },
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

final role = await AppDialogs.showSelection<String>(
  context,
  title: 'Select role',
  items: ['Administrator', 'Developer', 'Viewer'],
  itemBuilder: (item) => item,
);
```

### Widgets

```dart
AppCard(
  elevation: 4,
  padding: const EdgeInsets.all(16),
  child: Row(
    children: [
      const AppAvatar(name: 'John Doe', size: 48), // shows initials
      const SizedBox(width: 12),
      const Expanded(child: Text('Inbox')),
      AppBadge.count(count: unread), // "99+" above 99
    ],
  ),
);

const AppEmptyState(
  icon: Icons.search_off,
  title: 'No items found',
  message: 'Try adjusting your filters.',
);

AppProgress(value: 0.45, label: 'Download status');
```

### Extensions

```dart
'hello world'.capitalizeWords();   // 'Hello World'
'Hello, World!'.toSlug();          // 'hello-world'
'john@example.com'.maskEmail();    // 'j***@example.com'
'555-123-4567'.maskPhone();        // '******4567'
DateTime(2024, 1, 1, 15, 45).formattedDateTime; // 'Jan 1, 2024 at 3:45 PM'
[1, 2, 3, 4, 5].chunk(2);          // [[1, 2], [3, 4], [5]]
1234567.toCurrency();              // '$1,234,567'
22.ordinal;                        // '22nd'
```

More snippets are in [ADVANCED_EXAMPLES.md](ADVANCED_EXAMPLES.md).

## Example app

[`example/`](example/) is a runnable Flutter app that depends on the package through a path dependency (`uiflow: path: ../`). It is a three-tab showcase:

| Tab | Demonstrates |
| --- | --- |
| Widgets | `AppCard`, `AppBadge`, `AppAvatar`, `AppChip`, `AppDivider`, `AppProgress`, `AppEmptyState` |
| Forms & Buttons | `textFieldA`, `AppFormatters.phone/creditCard/currency`, `AppValidators.phone/creditCard`, `buttonA`, `loadButton` |
| Dialogs | `AppDialogs.showConfirmation/showSuccess/showError/showInput/showSelection` |

```bash
cd example
flutter pub get
flutter run            # pick any connected device, or: flutter run -d chrome
flutter test           # widget tests for the showcase
```

No screenshots are committed to the repository yet.

## Architecture

`uiflow` is a Flutter plugin package, but its value is in pure Dart/Flutter code. A single barrel file re-exports everything; components depend on the shared config layer (colors, sizes, text styles) and a few third-party packages. The method channel is the unused plugin template.

```mermaid
flowchart TD
    App["Your Flutter app / example app"] --> Barrel["package:uiflow/uiflow.dart<br/>(barrel export)"]

    Barrel --> Components
    Barrel --> Config
    Barrel --> Platform

    subgraph Components["lib/src/components"]
        Widgets["advanced_widgets.dart<br/>AppBadge, AppCard, AppChip,<br/>AppAvatar, AppProgress, ..."]
        Dialogs["dialogs.dart<br/>AppDialogs"]
        Anim["animations.dart<br/>AppAnimations, ShimmerLoading, ..."]
        Buttons["buttons.dart<br/>textFieldA, buttonA, loadButton"]
        Misc["loading, toast_show, fonts,<br/>widgets_display, images_preview,<br/>multiple_item_select, general,<br/>reposnsiveness"]
    end

    subgraph Config["lib/src/config"]
        Theme["themes/theme_manager.dart<br/>light and dark ThemeData"]
        Managers["utils/managers<br/>AppValidators, AppFormatters,<br/>extensions, values, constants"]
        Styles["utils/styles<br/>AppColors, AppFontSize,<br/>text styles"]
    end

    subgraph Platform["Plugin template"]
        PI["UiflowPlatform<br/>(platform interface)"]
        MC["MethodChannelUiflow"]
        Web["UiflowWeb"]
        Native["Android / iOS / macOS /<br/>Linux / Windows plugins<br/>getPlatformVersion only"]
    end

    Components --> Styles
    Components --> Managers
    Theme --> Styles
    PI --> MC --> Native
    PI --> Web

    Components --> Deps["google_fonts, hexcolor,<br/>loading_animation_widget,<br/>flutter_icon_snackbar, url_launcher"]
```

There is no state-management library; stateful widgets (`MultipleItemSelect`, the animation widgets) use plain `StatefulWidget` state.

## Tech stack

From `pubspec.yaml` (resolved versions from a local `flutter pub get` in brackets):

| Package | Constraint | Used for |
| --- | --- | --- |
| `flutter`, `flutter_web_plugins` | SDK | Framework, web plugin registration |
| `plugin_platform_interface` | `^2.1.8` [2.1.8] | Plugin template |
| `web` | `^1.1.1` [1.1.1] | `UiflowWeb` |
| `url_launcher` | `^6.3.1` [6.3.2] | `openUrl` |
| `loading_animation_widget` | `^1.3.0` [1.3.0] | `loadingAnimation`, `loadButton` |
| `flutter_icon_snackbar` | `^1.2.1` [1.3.0] | `showToast` |
| `google_fonts` | `^8.1.0` [8.2.1] | `fontAlmarai`, `fontPoppins`, `textFieldA`, ... |
| `hexcolor` | `^3.0.1` [3.1.3] | Hex colors in `buttons.dart` |
| `flutter_lints` (dev) | `^6.0.0` [6.0.0] | Lint rules (`analysis_options.yaml`) |
| `flutter_test`, `integration_test` (dev) | SDK | Tests |

Platforms registered in `pubspec.yaml`: Android, iOS, Linux, macOS, Windows, web. The UI code is platform-independent Flutter; the repository's automated checks run on the Dart VM only (see [Testing](#testing)).

## Project structure

```text
uiflow/
├── lib/
│   ├── uiflow.dart                       # barrel export + Uiflow plugin class
│   ├── uiflow_platform_interface.dart    # plugin template
│   ├── uiflow_method_channel.dart        # plugin template
│   ├── uiflow_web.dart                   # plugin template (web)
│   └── src/
│       ├── components/
│       │   ├── advanced_widgets.dart     # AppBadge, AppChip, AppCard, AppAvatar, AppDivider, AppEmptyState, AppProgress
│       │   ├── animations.dart           # AppAnimations, AnimatedFadeIn/SlideIn/ScaleIn, StaggeredListAnimation, ShimmerLoading
│       │   ├── buttons.dart              # textFieldA, buttonA, loadButton
│       │   ├── dialogs.dart              # AppDialogs
│       │   ├── fonts.dart                # Google Fonts helpers
│       │   ├── general.dart              # generateCode, validateForm, openUrl, ...
│       │   ├── images_preview.dart
│       │   ├── loading.dart
│       │   ├── multiple_item_select.dart
│       │   ├── reposnsiveness.dart       # getWidth, getHeight, getCube, padBox
│       │   ├── toast_show.dart
│       │   └── widgets_display.dart
│       └── config/
│           ├── themes/theme_manager.dart
│           └── utils/
│               ├── managers/             # app_validators, app_formatters, app_extensions, app_values, app_constants, app_enums, app_assets
│               └── styles/               # app_colors, app_fonts, app_textstyles
├── test/                                 # unit tests (see Testing)
├── example/                              # runnable showcase app + widget/integration tests
├── android/ ios/ macos/ linux/ windows/  # native plugin template code
├── assets/logo.png
├── ADVANCED_EXAMPLES.md
├── CHANGELOG.md
├── CONTRIBUTING.md
└── LICENSE                               # Apache License 2.0
```

## Development

```bash
git clone https://github.com/Syf-Almjd/uiflow.git
cd uiflow
flutter pub get
flutter analyze        # analyses lib/, test/ and example/
flutter test           # package unit tests
cd example && flutter test
```

## Testing

| Suite | Location | What it covers |
| --- | --- | --- |
| Validators | `test/validators_test.dart` | Every `AppValidators` rule, including the Luhn check and `combine` ordering |
| Formatters | `test/formatters_test.dart` | `AppFormatters` phone, card, date, expiry, SSN, case and filtering formatters |
| Extensions | `test/extensions_test.dart` | `String`, `DateTime`, `List`, `int` and `double` extensions |
| Constants | `test/uiflow_test.dart` | Design tokens are defined |
| Method channel | `test/uiflow_method_channel_test.dart` | Plugin template channel call (mocked) |
| Example widgets | `example/test/widget_test.dart` | Showcase renders its tabs; the badge counter updates |
| Integration | `example/integration_test/plugin_integration_test.dart` | `getPlatformVersion` on a real device (not run in CI) |

Not yet covered: widget tests for the individual components, dialogs and animations, and `AppFormatters.currency` (it has a known bug, below).

CI (`.github/workflows/ci.yml`) runs `flutter analyze` and both test suites on every push and pull request.

## Security considerations

These follow from what the code does; there is no backend, storage or authentication in the package.

- **Validators are client-side only.** `AppValidators` improves form UX; it is not a substitute for server-side validation. The email and URL checks are regular-expression heuristics.
- **`generateCode()` is not cryptographically secure.** It uses `dart:math` `Random()`, not `Random.secure()`. Do not use it for passwords, OTPs or tokens.
- **`openUrl()` launches any string it is given** in an external application. Validate or allow-list URLs that come from user input or remote data.
- **Masking is cosmetic.** `maskEmail()` and `maskPhone()` change how a value is displayed; the original value is still in memory.
- **Runtime font fetching.** Helpers built on `google_fonts` download font files over HTTPS at runtime unless the fonts are bundled in the app. Consider this for offline or privacy-sensitive apps.
- The iOS plugin ships a `PrivacyInfo.xcprivacy` declaring no tracking, no tracking domains and no collected data types.

## Limitations and known issues

All of these were found by reading the code or running it locally:

1. **SDK constraint is lower than reality.** `pubspec.yaml` declares Flutter `>=3.22.0` / Dart `>=3.4.0`, but `google_fonts ^8.1.0` requires Flutter `>=3.35.0` / Dart `^3.9.0`, and `flutter_lints ^6.0.0` requires Dart `^3.8.0`.
2. **`AppFormatters.currency()` scales incorrectly.** It divides by `10 * decimals` instead of `10^decimals`, so typing `1234` with the default two decimals produces `$61.70` instead of `$12.34`.
3. **`int.ordinal` only special-cases 11–13,** so `111.ordinal` returns `111st`.
4. **`getDateTimeToDay()` compares only the day of the month,** so a date on the same day of a different month is labelled "Today", and month boundaries are not handled for "Tomorrow"/"Yesterday".
5. **Missing assets.** `AppAssets` points to `assets/logo/…` and `assets/components/…` files that are not in the repository (only `assets/logo.png` exists), so `getSkeletonLoading()` and `chooseFile()` cannot load their images.
6. **`previewBase64Image()` throws for the placeholder value.** When `fileUser == AppConstants.noPhotoUser`, it decodes `AppConstants.sampleBase64Image`, which is the string `"NOPHOTO"` and not valid base64.
7. **`buttonA()` ignores `width`;** the container width is computed from `height`.
8. **Leftover app constants.** `AppConstants` includes values from another app (`appTitle = "TASKFORCE HR"`, Firebase collection paths, profile menu labels).
9. **Theme font families are not bundled.** The themes reference `poppins` and text styles reference `Montserrat` by family name, but no font files are declared, so the platform default font is used unless the host app provides them.
10. **`showToast()` needs an extra import.** Its `SnackBarType` argument comes from `flutter_icon_snackbar`, which `uiflow` does not re-export, and its `context` parameter is untyped.
11. **Native code is template-only** and uses the template package id `com.example.uiflow`.
12. **Platform coverage is unverified in CI.** Six platforms are registered, but automated checks run on the Dart VM only.

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md). Bug reports and feature requests use the templates in [`.github/ISSUE_TEMPLATE`](.github/ISSUE_TEMPLATE).

## License

Licensed under the [Apache License 2.0](LICENSE).

## Author

Built by [Saif Almajd](https://github.com/Syf-Almjd). Other packages: [pub.dev publisher page](https://pub.dev/publishers/saifalmajd.blogspot.com/packages).
