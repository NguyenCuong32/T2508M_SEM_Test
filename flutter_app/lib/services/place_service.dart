import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/place.dart';

class PlaceService {
  PlaceService({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;
  static const _baseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'http://10.0.2.2:8080',
  );

  Future<List<Place>> getAllPlace() async {
    final response = await _client
        .get(Uri.parse('$_baseUrl/api/places'))
        .timeout(const Duration(seconds: 12));
    _requireSuccess(response);
    final payload =
        jsonDecode(utf8.decode(response.bodyBytes)) as List<dynamic>;
    return payload
        .map((item) => Place.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<Place> setFavorite(Place place, bool favorite) async {
    final uri = Uri.parse('$_baseUrl/api/places/${place.id}/favorite')
        .replace(queryParameters: {'favorite': '$favorite'});
    final response =
        await _client.put(uri).timeout(const Duration(seconds: 12));
    _requireSuccess(response);
    return Place.fromJson(
        jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>);
  }

  Future<Place> createPlace({
    required String name,
    required String country,
    required double rating,
    required String imageUrl,
  }) async {
    final response = await _client
        .post(
          Uri.parse('$_baseUrl/api/places'),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode({
            'name': name,
            'country': country,
            'rating': rating,
            'imageUrl': imageUrl,
          }),
        )
        .timeout(const Duration(seconds: 12));
    _requireSuccess(response);
    return Place.fromJson(
        jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>);
  }

  Future<Place> updatePlace({
    required Place place,
    required String name,
    required String country,
    required double rating,
    required String imageUrl,
  }) async {
    final response = await _client
        .put(Uri.parse('$_baseUrl/api/places/${place.id}'),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({
              'name': name,
              'country': country,
              'rating': rating,
              'imageUrl': imageUrl,
            }))
        .timeout(const Duration(seconds: 12));
    _requireSuccess(response);
    return Place.fromJson(
        jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>);
  }

  Future<void> deletePlace(int id) async {
    final response = await _client
        .delete(Uri.parse('$_baseUrl/api/places/$id'))
        .timeout(const Duration(seconds: 12));
    _requireSuccess(response);
  }

  void dispose() => _client.close();

  void _requireSuccess(http.Response response) {
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception('Server returned ${response.statusCode}');
    }
  }
}
