import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../models/hotel_model.dart';

/// Service for fetching hotels from the Spring Boot REST API.
class HotelService {
  HotelService({http.Client? client, this.customBaseUrl})
      : _client = client ?? http.Client();

  final http.Client _client;
  final String? customBaseUrl;

  String get baseUrl {
    if (customBaseUrl != null && customBaseUrl!.isNotEmpty) {
      return customBaseUrl!;
    }
    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
      return 'http://10.0.2.2:8080/api/hotels';
    }
    return 'http://localhost:8080/api/hotels';
  }

  Future<List<Hotel>> getAllHotels() async {
    final uri = Uri.parse('$baseUrl/getAllHotel');
    final response = await _client
        .get(uri, headers: {'Accept': 'application/json'})
        .timeout(const Duration(seconds: 10));

    if (response.statusCode != 200) {
      throw Exception('Failed to load hotels (HTTP ${response.statusCode})');
    }

    final decoded = jsonDecode(utf8.decode(response.bodyBytes));
    if (decoded is! List) {
      throw const FormatException('Unexpected hotel response format.');
    }

    return decoded
        .map((item) => Hotel.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
