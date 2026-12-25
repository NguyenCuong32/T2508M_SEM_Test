import 'dart:convert';

import 'package:http/http.dart' as http;

import '../core/constants/api_constants.dart';
import '../models/place.dart';

/// Service responsible for communicating with the Spring Boot Travel API.
class PlaceService {
  PlaceService({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;

  Future<List<Place>> getAllPlace() async {
    final uri = Uri.parse(ApiConstants.getAllPlaceUrl);
    final response = await _client
        .get(
          uri,
          headers: const {'Accept': 'application/json'},
        )
        .timeout(const Duration(seconds: 10));

    if (response.statusCode != 200) {
      throw Exception(
        'Failed to load places (HTTP ${response.statusCode}).',
      );
    }

    final decoded = jsonDecode(utf8.decode(response.bodyBytes));
    if (decoded is! List<dynamic>) {
      throw const FormatException('Unexpected response format for getAllPlace.');
    }

    return decoded
        .whereType<Map<String, dynamic>>()
        .map(Place.fromJson)
        .toList();
  }
}
