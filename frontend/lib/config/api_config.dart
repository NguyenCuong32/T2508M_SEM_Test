import 'package:flutter/foundation.dart';

class ApiConfig {
  static const String _overrideBaseUrl = String.fromEnvironment('API_BASE_URL');

  static String get baseUrl {
    if (_overrideBaseUrl.isNotEmpty) {
      return _overrideBaseUrl;
    }
    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
      return 'http://10.0.2.2:8080';
    }
    return 'http://localhost:8080';
  }

  static String get getAllPlaceEndpoint => '$baseUrl/api/places/getAllPlace';

  static Uri get getAllPlaceUri => Uri.parse(getAllPlaceEndpoint);

  static String resolveImageUrl(String path) {
    if (path.isEmpty) {
      return '';
    }
    if (path.startsWith('http://') || path.startsWith('https://')) {
      return path;
    }
    if (path.startsWith('/')) {
      return '$baseUrl$path';
    }
    return '$baseUrl/$path';
  }

  static String fallbackAssetPath(String imageUrl) {
    if (imageUrl.startsWith('assets/')) {
      return imageUrl;
    }
    final segments = imageUrl.split('/');
    final fileName = segments.isNotEmpty ? segments.last : '';
    if (fileName.isEmpty) {
      return '';
    }
    return 'assets/images/$fileName';
  }
}
