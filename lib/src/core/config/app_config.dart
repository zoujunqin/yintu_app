import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:spring_slumber_app/src/core/env/app_environment.dart';

final appConfigProvider = Provider<AppConfig>(
  (ref) => AppConfig.fromEnvironment(),
);

class AppConfig {
  const AppConfig({
    required this.appName,
    required this.apiBaseUrl,
    required this.environment,
    required this.enableVerboseLogs,
  });

  factory AppConfig.fromEnvironment() {
    const rawEnvironment = String.fromEnvironment(
      'APP_ENV',
      defaultValue: 'development',
    );
    final environment = appEnvironmentFromValue(rawEnvironment);
    const configuredBaseUrl = String.fromEnvironment('API_BASE_URL');

    return AppConfig(
      appName: const String.fromEnvironment(
        'APP_NAME',
        defaultValue: 'Spring Slumber',
      ),
      apiBaseUrl: configuredBaseUrl.isEmpty
          ? environment.defaultApiBaseUrl
          : configuredBaseUrl,
      environment: environment,
      enableVerboseLogs: const bool.fromEnvironment('ENABLE_VERBOSE_LOGS'),
    );
  }

  final String appName;
  final String apiBaseUrl;
  final AppEnvironment environment;
  final bool enableVerboseLogs;
}
