abstract final class AppConfig {
  static const apiBaseUrl = String.fromEnvironment(
    'OMNIFY_BASE_URL',
    defaultValue: 'https://anime.omnifylabs.sbs',
  );
  static const appId = String.fromEnvironment('OMNIFY_APP_ID');
  static const googleServerClientId =
      String.fromEnvironment('GOOGLE_SERVER_CLIENT_ID');
}
