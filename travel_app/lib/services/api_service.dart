import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/place.dart';

class ApiService {
  static const baseUrl = String.fromEnvironment(
    'API_URL',
    defaultValue: 'http://10.0.2.2:8080',
  );

  static Future<List<Place>> getAllPlace() async {
    final response = await http
        .get(Uri.parse('$baseUrl/api/places/getAllPlace'))
        .timeout(const Duration(seconds: 8));
    if (response.statusCode != 200) {
      throw Exception('HTTP ${response.statusCode}');
    }
    final data = jsonDecode(utf8.decode(response.bodyBytes)) as List;
    return data
        .map((item) => Place.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
