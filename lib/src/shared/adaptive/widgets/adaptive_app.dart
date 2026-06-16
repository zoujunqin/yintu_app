import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:spring_slumber_app/src/shared/adaptive/adaptive_platform.dart';

/// Platform-aware top-level app widget.
///
/// - iOS / iPadOS → [CupertinoApp.router]
/// - Android       → [MaterialApp.router]
/// - HarmonyOS     → [MaterialApp.router] (compatible fallback)
class AdaptiveApp extends StatelessWidget {
  const AdaptiveApp.router({
    super.key,
    required this.routerConfig,
    this.title,
    this.debugShowCheckedModeBanner = true,
    this.theme,
    this.darkTheme,
    this.themeMode = ThemeMode.system,
    this.supportedLocales = const <Locale>[Locale('en'), Locale('zh')],
    this.localizationsDelegates,
    this.localeListResolutionCallback,
    this.localeResolutionCallback,
    this.onGenerateTitle,
    this.builder,
  });

  final RouterConfig<Object> routerConfig;
  final String? title;
  final bool debugShowCheckedModeBanner;
  final ThemeData? theme;
  final ThemeData? darkTheme;
  final ThemeMode themeMode;
  final List<Locale> supportedLocales;
  final List<LocalizationsDelegate<dynamic>>? localizationsDelegates;
  final LocaleListResolutionCallback? localeListResolutionCallback;
  final LocaleResolutionCallback? localeResolutionCallback;
  final GenerateAppTitle? onGenerateTitle;
  final TransitionBuilder? builder;

  @override
  Widget build(BuildContext context) {
    final platform = currentAdaptivePlatform();

    return platform.when(
      iOS: () => _buildCupertino(),
      android: () => _buildMaterial(),
      harmonyOS: () => _buildMaterial(),
    );
  }

  Widget _buildMaterial() {
    return MaterialApp.router(
      title: title,
      debugShowCheckedModeBanner: debugShowCheckedModeBanner,
      theme: theme,
      darkTheme: darkTheme,
      themeMode: themeMode,
      supportedLocales: supportedLocales,
      localizationsDelegates: localizationsDelegates,
      localeListResolutionCallback: localeListResolutionCallback,
      localeResolutionCallback: localeResolutionCallback,
      onGenerateTitle: onGenerateTitle,
      builder: builder,
      routerConfig: routerConfig,
    );
  }

  Widget _buildCupertino() {
    return CupertinoApp.router(
      title: title,
      debugShowCheckedModeBanner: debugShowCheckedModeBanner,
      theme: _toCupertinoTheme(theme),
      supportedLocales: supportedLocales,
      localizationsDelegates: localizationsDelegates,
      localeListResolutionCallback: localeListResolutionCallback,
      localeResolutionCallback: localeResolutionCallback,
      onGenerateTitle: onGenerateTitle,
      builder: builder,
      routerConfig: routerConfig,
    );
  }

  CupertinoThemeData? _toCupertinoTheme(ThemeData? material) {
    if (material == null) return null;
    final scheme = material.colorScheme;
    return CupertinoThemeData(
      brightness: material.brightness,
      primaryColor: scheme.primary,
      primaryContrastingColor: scheme.onPrimary,
      scaffoldBackgroundColor: scheme.surface,
      barBackgroundColor: scheme.surface,
      textTheme: CupertinoTextThemeData(
        primaryColor: scheme.primary,
        textStyle: material.textTheme.bodyLarge ?? const TextStyle(),
        navTitleTextStyle: material.textTheme.titleLarge ?? const TextStyle(),
        navLargeTitleTextStyle:
            material.textTheme.headlineSmall ?? const TextStyle(),
      ),
    );
  }
}
