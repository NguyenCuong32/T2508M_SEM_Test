import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/place.dart';

class PlaceService {
  // IP máy tính chạy ASP.NET Core API
  static const String baseUrl =
      'http://10.24.8.34:5049/api/places';

  static Future<List<Place>> getAllPlace() async {
    final response = await http
        .get(Uri.parse(baseUrl))
        .timeout(const Duration(seconds: 15));

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(
        utf8.decode(response.bodyBytes),
      );

      return data
          .map((json) => Place.fromJson(json))
          .toList();
    }

    throw Exception(
      'Không thể tải danh sách địa điểm: ${response.statusCode}',
    );
  }
}