import 'dart:convert';
import 'package:http/http.dart' as http;
import '../constants/api_constants.dart';
import '../models/place.dart';

class PlaceService {
  final http.Client _client;

  PlaceService({http.Client? client}) : _client = client ?? http.Client();

  Future<List<Place>> getAllPlace() async {
    final uri = Uri.parse(ApiConstants.getAllPlaceUrl);
    final response = await _client.get(
      uri,
      headers: {'Accept': 'application/json'},
    ).timeout(const Duration(seconds: 10));

    if (response.statusCode == 200) {
      final decoded = jsonDecode(utf8.decode(response.bodyBytes)) as List<dynamic>;
      return decoded
          .map((item) => Place.fromJson(item as Map<String, dynamic>))
          .toList();
    }

    throw Exception('Failed to load places (status: ${response.statusCode})');
  }

  Future<Place> toggleFavorite(int id) async {
    final uri = Uri.parse('${ApiConstants.baseUrl}${ApiConstants.placesEndpoint}/$id/favorite');
    final response = await _client.patch(
      uri,
      headers: {'Accept': 'application/json'},
    ).timeout(const Duration(seconds: 10));

    if (response.statusCode == 200) {
      final decoded = jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>;
      return Place.fromJson(decoded);
    }

    throw Exception('Failed to update favorite status (status: ${response.statusCode})');
  }
}
