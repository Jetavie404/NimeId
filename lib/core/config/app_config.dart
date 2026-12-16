abstract final class AppConfig {
  static const apiBaseUrl = String.fromEnvironment(
    'OMNIFY_BASE_URL',
    defaultValue: 'https://anime.omnifylabs.sbs',
  );
  static const appId = String.fromEnvironment(
    'OMNIFY_APP_ID',
    defaultValue: 'app_d835a1b90130',
  );
  static const googleServerClientId =
      String.fromEnvironment('GOOGLE_SERVER_CLIENT_ID');
}
