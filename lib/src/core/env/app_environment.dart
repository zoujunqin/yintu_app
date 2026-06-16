enum AppEnvironment { development, staging, production }

AppEnvironment appEnvironmentFromValue(String value) {
  return switch (value.trim().toLowerCase()) {
    'prod' || 'production' => AppEnvironment.production,
    'stage' || 'staging' => AppEnvironment.staging,
    _ => AppEnvironment.development,
  };
}

extension AppEnvironmentX on AppEnvironment {
  bool get isProduction => this == AppEnvironment.production;

  String get label {
    return switch (this) {
      AppEnvironment.development => 'development',
      AppEnvironment.staging => 'staging',
      AppEnvironment.production => 'production',
    };
  }

  String get defaultApiBaseUrl {
    return switch (this) {
      AppEnvironment.development => 'https://api.dev.spring-slumber.local',
      AppEnvironment.staging => 'https://api.staging.spring-slumber.local',
      AppEnvironment.production => 'https://api.spring-slumber.local',
    };
  }
}
