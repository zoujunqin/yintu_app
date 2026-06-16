# Platform Compatibility

## Version Policy

The project has two SDK tracks:

- Android and iOS use official Flutter stable. The checked FVM version is
  `3.41.7`.
- HarmonyOS/OpenHarmony uses Flutter-OH. Use the newest project-approved
  Flutter-OH branch that supports your DevEco Studio and OpenHarmony SDK.

The shared application code targets Flutter `>=3.35.0` and Dart `>=3.8.0`.
That allows current Riverpod/go_router releases while keeping the app inside
the newer Flutter-OH preview surface.

## Toolchain Matrix

| Target | SDK | Notes |
| --- | --- | --- |
| Android | Flutter stable 3.41.7 | Generate `android/` with official Flutter. |
| iOS | Flutter stable 3.41.7 | Requires macOS, Xcode, and CocoaPods. |
| HarmonyOS/OpenHarmony | Flutter-OH 3.35.x preview or newer | Generate `ohos/` with Flutter-OH, then build HAP from that SDK. |

For a production HarmonyOS release, validate the selected Flutter-OH branch
against your target API level before locking CI. If a stable Flutter-OH branch
lags behind Flutter `3.35`, lower this app's dependencies and Dart language
usage together instead of mixing SDK generations.

## Native Plugin Rule

Keep shared dependencies pure Dart or Flutter-SDK based unless the package has
an `ohos` implementation. Before adding a plugin, check all three targets:

- Android package implementation.
- iOS package implementation.
- HarmonyOS/OpenHarmony `ohos` implementation or Flutter-OH fork.

This scaffold intentionally avoids storage, device, notification, permission,
and media plugins until the product needs them.

## Build Commands

Official Flutter:

```sh
flutter pub get
flutter create --platforms android,ios .
flutter test
flutter build apk
flutter build ios --no-codesign
```

Flutter-OH:

```sh
flutter pub get
flutter create --platforms ohos .
flutter build hap
```

Open the generated `ohos/` directory with DevEco Studio for signing,
permissions, and device deployment.
