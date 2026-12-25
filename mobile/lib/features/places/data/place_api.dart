import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import 'place.dart';

class PlaceApi {
  PlaceApi() : _baseUri = _defaultBaseUri();

  final Uri _baseUri;

  static Uri _defaultBaseUri() {
    const configuredUrl = String.fromEnvironment('API_BASE_URL');
    if (configuredUrl.isNotEmpty) return Uri.parse(configuredUrl);

    final android = !kIsWeb && defaultTargetPlatform == TargetPlatform.android;
    return Uri.parse(
      android ? 'http://10.0.2.2:8080' : 'http://localhost:8080',
    );
  }

  Future<List<Place>> getAllPlace() async {
    final url = _baseUri.resolve('/api/places/getAllPlace');
    final response = await http
        .get(url, headers: {'Accept': 'application/json'})
        .timeout(const Duration(seconds: 8));

    if (response.statusCode != 200) {
      throw http.ClientException('HTTP ${response.statusCode}', url);
    }
    final places = jsonDecode(utf8.decode(response.bodyBytes)) as List;
    return places
        .map((entry) => Place.fromJson(entry as Map<String, dynamic>, _baseUri))
        .toList(growable: false);
  }
}
