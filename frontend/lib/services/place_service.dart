import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../models/place.dart';

class PlaceService {
  PlaceService({http.Client? client}) : _client = client ?? http.Client();

  static const _androidEmulatorUrl =
      'http://10.0.2.2:8080/api/places/getAllPlace';
  static const _webUrl = 'http://localhost:8080/api/places/getAllPlace';

  final http.Client _client;

  Future<List<Place>> getAllPlaces() async {
    final uri = Uri.parse(kIsWeb ? _webUrl : _androidEmulatorUrl);
    final response = await _client.get(uri);

    if (response.statusCode != 200) {
      throw http.ClientException(
        'Failed to load places (HTTP ${response.statusCode})',
        uri,
      );
    }

    final decoded = jsonDecode(response.body) as List<dynamic>;
    return decoded
        .map((item) => Place.fromJson(item as Map<String, dynamic>))
        .toList(growable: false);
  }
}
