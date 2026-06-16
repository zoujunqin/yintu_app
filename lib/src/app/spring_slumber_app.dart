import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:spring_slumber_app/src/router/app_router.dart';
import 'package:spring_slumber_app/src/core/config/app_config.dart';
import 'package:spring_slumber_app/src/core/env/app_environment.dart';
import 'package:spring_slumber_app/src/shared/adaptive/adaptive.dart';
import 'package:spring_slumber_app/src/shared/l10n/app_localizations.dart';
import 'package:spring_slumber_app/src/shared/theme/app_theme.dart';

class SpringSlumberApp extends ConsumerWidget {
  const SpringSlumberApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final config = ref.watch(appConfigProvider);
    final router = ref.watch(routerProvider);

    return AdaptiveApp.router(
      title: config.appName,
      debugShowCheckedModeBanner: !config.environment.isProduction,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      routerConfig: router,
      supportedLocales: const <Locale>[Locale('en'), Locale('zh')],
      localizationsDelegates: const <LocalizationsDelegate<dynamic>>[
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ],
      localeListResolutionCallback: (locales, supportedLocales) {
        for (final locale in locales ?? <Locale>[]) {
          if (supportedLocales.contains(Locale(locale.languageCode))) {
            return Locale(locale.languageCode);
          }
        }
        return const Locale('en');
      },
    );
  }
}
