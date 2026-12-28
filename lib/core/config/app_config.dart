/// Application-wide configuration values.
///
/// Override values at build/run time using `--dart-define`:
/// ```bash
/// flutter run --dart-define=API_BASE_URL=https://api.example.com
/// ```
abstract final class AppConfig {
  /// Base URL for HTTP API requests.
  static const String apiBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'https://jsonplaceholder.typicode.com',
  );

  /// Default network connection timeout.
  static const Duration connectTimeout = Duration(seconds: 15);

  /// Default network receive timeout.
  static const Duration receiveTimeout = Duration(seconds: 15);
}
