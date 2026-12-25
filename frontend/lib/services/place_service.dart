import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../models/place_model.dart';

/// Service responsible for communicating with the Spring Boot Places REST API.
class PlaceService {
  PlaceService({http.Client? client, this.customBaseUrl})
      : _client = client ?? http.Client();

  final http.Client _client;
  final String? customBaseUrl;

  /// Resolves the appropriate base URL for the current platform:
  /// - Android Emulator: `http://10.0.2.2:8080/api/places`
  /// - Web / iOS Simulator / Desktop: `http://localhost:8080/api/places`
  ///
  /// Note: If running on a physical device, pass your machine's LAN IP via
  /// [customBaseUrl], e.g. `http://192.168.1.10:8080/api/places`.
  String get baseUrl {
    if (customBaseUrl != null && customBaseUrl!.isNotEmpty) {
      return customBaseUrl!;
    }
    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
      return 'http://10.0.2.2:8080/api/places';
    }
    return 'http://localhost:8080/api/places';
  }

  /// Full endpoint URL for fetching all places.
  String get getAllPlaceEndpoint => '$baseUrl/getAllPlace';

  /// Fetches the list of all travel destinations from `GET /api/places/getAllPlace`.
  Future<List<Place>> getAllPlaces() async {
    final uri = Uri.parse(getAllPlaceEndpoint);
    final response = await _client
        .get(uri, headers: {'Accept': 'application/json'})
        .timeout(const Duration(seconds: 10));

    if (response.statusCode != 200) {
      throw Exception(
        'Failed to load places (HTTP ${response.statusCode})',
      );
    }

    final decoded = jsonDecode(utf8.decode(response.bodyBytes));
    if (decoded is! List) {
      throw const FormatException('Unexpected response format from API.');
    }

    return decoded
        .map((item) => Place.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
