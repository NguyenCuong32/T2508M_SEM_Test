import 'dart:convert';

import 'package:http/http.dart' as http;

import '../config/api_config.dart';
import '../models/place.dart';

class PlaceService {
  const PlaceService();

  Future<List<Place>> getAllPlace() async {
    final response = await http
        .get(ApiConfig.places)
        .timeout(const Duration(seconds: 10));
    if (response.statusCode != 200) {
      throw http.ClientException(
        'HTTP ${response.statusCode}',
        ApiConfig.places,
      );
    }
    final data = jsonDecode(utf8.decode(response.bodyBytes)) as List;
    return data.cast<Map<String, dynamic>>().map(Place.fromJson).toList();
  }
}
