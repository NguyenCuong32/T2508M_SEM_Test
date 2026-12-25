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

  static Future<int> book(Map<String, dynamic> request) =>
      _submit(request, false);
  static Future<int> bookFlight(Map<String, dynamic> request) =>
      _submit(request, true);
  static Future<int> _submit(Map<String, dynamic> request, bool flight) async {
    final endpoint = flight ? "flight-bookings" : "bookings";
    final response = await http
        .post(
          Uri.parse('$baseUrl/api/$endpoint'),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode(request),
        )
        .timeout(const Duration(seconds: 10));
    if (response.statusCode == 201) {
      return jsonDecode(response.body)['id'] as int;
    }
    if (response.statusCode == 400) {
      throw FormatException(
        flight
            ? 'Choose a future departure and 1–9 passengers.'
            : 'Check your travel dates and guest count.',
      );
    }
    if (response.statusCode == 409 || response.statusCode == 404) {
      throw const FormatException(
        'Offer details changed. Reopen the app for current prices.',
      );
    }
    throw Exception('HTTP ${response.statusCode}');
  }
}
