import 'dart:convert';
import 'package:http/http.dart' as http;
import '../model/place.dart';

class PlaceService{
    // Android Emulator dung 10.0.2.2 thay vi localhost
    // Flutter Web / Windows / iOS Simulator dung localhost
  static const String baseUrl = 'http://10.0.2.2:8080/api';

  Future<List<Place>> getAllPlace() async {
    final response = await http.get(Uri.parse('$baseUrl/getAllPlace'));

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(utf8.decode(response.bodyBytes));
      return data.map((item) => Place.fromJson(item)).toList();
    } else {
      throw Exception('Failed to load places (${response.statusCode})');
    }
  }
}