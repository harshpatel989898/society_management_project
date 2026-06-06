class AppEnv {
  const AppEnv._();

  static const String appName = 'Society Management';
  static const String apiBaseUrl = String.fromEnvironment('API_BASE_URL');
}
