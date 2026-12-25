import 'package:flutter/foundation.dart';

/// Immutable API configuration for connecting to the Spring Boot backend.
class ApiConfig {
  final String baseUrl;
  final Duration timeout;

  const ApiConfig({
    required this.baseUrl,
    this.timeout = const Duration(seconds: 3),
  });

  Uri get getAllPlaceUri => Uri.parse('$baseUrl/api/places/getAllPlace');
  Uri get bookingsUri => Uri.parse('$baseUrl/api/bookings');
  Uri bookingByIdUri(String id) => Uri.parse('$baseUrl/api/bookings/$id');

  factory ApiConfig.defaultConfig() {
    const envBaseUrl = String.fromEnvironment('API_BASE_URL');
    if (envBaseUrl.isNotEmpty) {
      return const ApiConfig(baseUrl: envBaseUrl);
    }
    final defaultHost = !kIsWeb && defaultTargetPlatform == TargetPlatform.android
        ? 'http://10.0.2.2:8080'
        : 'http://localhost:8080';
    return ApiConfig(baseUrl: defaultHost);
  }
}
