abstract final class ApiConfig {
  static const port = int.fromEnvironment('API_PORT', defaultValue: 8080);
  static final places = Uri.http('10.0.2.2:$port', '/api/places/getAllPlace');
}
