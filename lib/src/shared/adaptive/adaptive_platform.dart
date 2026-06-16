import 'dart:io' show Platform;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

enum AdaptivePlatform { iOS, android, harmonyOS }

AdaptivePlatform currentAdaptivePlatform() {
  final target = defaultTargetPlatform;
  if (target == TargetPlatform.iOS) return AdaptivePlatform.iOS;

  try {
    if (Platform.operatingSystem == 'ohos') return AdaptivePlatform.harmonyOS;
  } catch (_) {}

  return AdaptivePlatform.android;
}

extension AdaptivePlatformX on AdaptivePlatform {
  bool get isApple => this == AdaptivePlatform.iOS;
  bool get isAndroid => this == AdaptivePlatform.android;
  bool get isHarmonyOS => this == AdaptivePlatform.harmonyOS;

  T when<T>({
    required T Function() iOS,
    required T Function() android,
    T Function()? harmonyOS,
  }) {
    return switch (this) {
      AdaptivePlatform.iOS => iOS(),
      AdaptivePlatform.android => android(),
      AdaptivePlatform.harmonyOS => harmonyOS?.call() ?? android(),
    };
  }

  T maybeWhen<T>({
    T Function()? iOS,
    required T Function() orElse,
    T Function()? android,
    T Function()? harmonyOS,
  }) {
    return switch (this) {
      AdaptivePlatform.iOS => iOS?.call() ?? orElse(),
      AdaptivePlatform.android => android?.call() ?? orElse(),
      AdaptivePlatform.harmonyOS => harmonyOS?.call() ?? orElse(),
    };
  }
}
