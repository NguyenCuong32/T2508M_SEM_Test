import 'dart:convert';
import 'package:http/http.dart' as http;
import '../core/config/api_config.dart';
import '../core/exceptions/place_api_exception.dart';
import '../models/place.dart';
import 'i_place_repository.dart';

/// Pure REST API implementation targeting Spring Boot `/api/places/getAllPlace`.
/// Throws [PlaceApiException] on failures instead of silently falling back (LSP & SRP).
class ApiPlaceRepository implements IPlaceRepository {
  final ApiConfig _config;
  final http.Client _httpClient;

  ApiPlaceRepository({
    ApiConfig? config,
    http.Client? httpClient,
  })  : _config = config ?? ApiConfig.defaultConfig(),
        _httpClient = httpClient ?? http.Client();

  @override
  Future<List<Place>> getAllPlace() async {
    try {
      final response = await _httpClient
          .get(_config.getAllPlaceUri)
          .timeout(_config.timeout);

      if (response.statusCode != 200) {
        throw PlaceApiException(
          'Failed to load places from server',
          statusCode: response.statusCode,
        );
      }

      final decoded = json.decode(response.body);
      if (decoded is! List<dynamic>) {
        throw const PlaceApiException('Invalid response format: expected JSON array');
      }

      return decoded
          .map((item) => Place.fromJson(item as Map<String, dynamic>))
          .toList();
    } on PlaceApiException {
      rethrow;
    } catch (e) {
      throw PlaceApiException('Unable to fetch places: $e');
    }
  }
}
