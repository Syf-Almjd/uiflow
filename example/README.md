# uiflow example

A runnable showcase for the [uiflow](https://pub.dev/packages/uiflow) package. It depends on the package in the parent directory through a path dependency, so it always runs against the local source.

## What it shows

`lib/main.dart` builds a three-tab app themed with `getApplicationTheme()`:

| Tab | uiflow API used |
| --- | --- |
| Widgets | `AppCard`, `AppBadge`, `AppAvatar`, `AppChip`, `AppDivider`, `AppProgress`, `AppEmptyState` |
| Forms & Buttons | `textFieldA`, `AppFormatters.phone()`, `AppFormatters.creditCard()`, `AppFormatters.currency()`, `AppValidators.phone`, `AppValidators.creditCard`, `buttonA`, `loadButton` |
| Dialogs | `AppDialogs.showConfirmation`, `showSuccess`, `showError`, `showInput`, `showSelection` |

## Run it

```bash
flutter pub get
flutter run              # any connected device, or: flutter run -d chrome
```

## Tests

```bash
flutter test                               # widget tests (test/widget_test.dart)
flutter test integration_test              # needs a device; calls getPlatformVersion
```
