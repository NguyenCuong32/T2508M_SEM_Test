import 'dart:convert';

import 'package:http/http.dart' as http;

import '../config/api_config.dart';
import '../models/place.dart';

class PlaceService {
  PlaceService({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;

  Future<List<Place>> getAllPlace() async {
    final response = await _client
        .get(
          ApiConfig.getAllPlaceUri,
          headers: const {'Accept': 'application/json'},
        )
        .timeout(const Duration(seconds: 10));

    if (response.statusCode != 200) {
      throw Exception('Failed to load places (HTTP ${response.statusCode})');
    }

    final decoded = jsonDecode(utf8.decode(response.bodyBytes));
    if (decoded is! List) {
      throw const FormatException('Invalid JSON format from getAllPlace');
    }

    return decoded
        .map((item) => Place.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<List<Place>> searchPlaces(String keyword) async {
    final uri = Uri.parse('${ApiConfig.baseUrl}/api/places/search')
        .replace(queryParameters: {'keyword': keyword});

    final response = await _client
        .get(uri, headers: const {'Accept': 'application/json'})
        .timeout(const Duration(seconds: 10));

    if (response.statusCode != 200) {
      throw Exception('Failed to search places (HTTP ${response.statusCode})');
    }

    final decoded = jsonDecode(utf8.decode(response.bodyBytes));
    if (decoded is! List) {
      throw const FormatException('Invalid JSON format from searchPlaces');
    }

    return decoded
        .map((item) => Place.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<Place> getPlaceById(int id) async {
    final uri = Uri.parse('${ApiConfig.baseUrl}/api/places/$id');
    final response = await _client
        .get(uri, headers: const {'Accept': 'application/json'})
        .timeout(const Duration(seconds: 10));

    if (response.statusCode != 200) {
      throw Exception('Failed to load place (HTTP ${response.statusCode})');
    }

    final decoded = jsonDecode(utf8.decode(response.bodyBytes));
    if (decoded is! Map<String, dynamic>) {
      throw const FormatException('Invalid JSON format from getPlaceById');
    }

    return Place.fromJson(decoded);
  }

  void dispose() {
    _client.close();
  }
}
