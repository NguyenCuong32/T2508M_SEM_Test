import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../models/place.dart';

/// Service layer responsible for communicating with the Spring Boot Place API.
class PlaceService {
  final http.Client _client;
  final String baseUrl;

  PlaceService({
    http.Client? client,
    String? baseUrl,
  })  : _client = client ?? http.Client(),
        baseUrl = baseUrl ?? resolveDefaultBaseUrl();

  /// Resolves the default backend host based on the current runtime platform.
  static String resolveDefaultBaseUrl() {
    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
      return 'http://10.0.2.2:8080';
    }
    return 'http://localhost:8080';
  }

  /// Fetches all places from the Spring Boot `getAllPlace` endpoint.
  Future<List<Place>> getAllPlace() async {
    final uri = Uri.parse('$baseUrl/getAllPlace');
    final response = await _client.get(uri).timeout(const Duration(seconds: 10));

    if (response.statusCode != 200) {
      throw Exception('Failed to load places (HTTP ${response.statusCode})');
    }

    final decoded = jsonDecode(response.body);
    if (decoded is! List) {
      throw const FormatException('Expected a JSON list from getAllPlace');
    }

    return decoded
        .whereType<Map<String, dynamic>>()
        .map(Place.fromJson)
        .toList();
  }

  void dispose() {
    _client.close();
  }
}
