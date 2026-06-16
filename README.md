# Spring Slumber App

Flutter application shell for Android, iOS, and HarmonyOS/OpenHarmony targets.

## Baseline

- Android/iOS primary SDK: Flutter stable `3.41.7` with Dart `3.11`.
- HarmonyOS/OpenHarmony SDK line: Flutter-OH `3.35.x` preview or newer.
- Minimum project constraints: Flutter `>=3.35.0`, Dart `>=3.8.0`.
- State management: Riverpod `3.x`.
- Navigation: go_router `17.x`.
- Networking: Dio `5.x`.

The official Flutter stable channel currently moves faster than Flutter-OH.
This project keeps application code and dependencies on a Flutter `3.35+`
surface so the same `lib/` code can be built by recent Flutter-OH toolchains
while still running on the latest official Flutter for Android and iOS.

## First Run

Install either the official Flutter SDK or FVM, then run:

```sh
flutter pub get
flutter test
flutter run
```

If the generated platform folders are missing, create them with the SDK you are
using:

```sh
flutter create --platforms android,ios .
```

For HarmonyOS/OpenHarmony, use the Flutter-OH SDK and generate the `ohos`
platform:

```sh
flutter create --platforms ohos .
flutter build hap
```

See [docs/platform-compatibility.md](docs/platform-compatibility.md) for the
toolchain matrix and platform notes.

## Dart Defines

Runtime configuration is supplied through compile-time environment values:

```sh
flutter run \
  --dart-define=APP_ENV=development \
  --dart-define=APP_NAME="Spring Slumber" \
  --dart-define=API_BASE_URL=https://api.spring-slumber.local
```

Supported `APP_ENV` values are `development`, `staging`, and `production`.
