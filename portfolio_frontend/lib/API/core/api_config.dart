class ApiConfig {
  static const String _defaultBaseUrl = 'http://192.168.0.152:8000';

  static const String baseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: _defaultBaseUrl,
  );

  static const String websiteBaseUrl = '$baseUrl/api/v1/website';
}
