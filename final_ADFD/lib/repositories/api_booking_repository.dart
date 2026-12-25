import 'dart:convert';
import 'package:http/http.dart' as http;
import '../core/config/api_config.dart';
import '../core/exceptions/place_api_exception.dart';
import '../models/booking.dart';
import '../models/create_booking_request.dart';
import 'i_booking_repository.dart';

/// Pure REST API implementation targeting Spring Boot `/api/bookings`.
class ApiBookingRepository implements IBookingRepository {
  final ApiConfig _config;
  final http.Client _httpClient;

  ApiBookingRepository({
    ApiConfig? config,
    http.Client? httpClient,
  })  : _config = config ?? ApiConfig.defaultConfig(),
        _httpClient = httpClient ?? http.Client();

  @override
  Future<List<Booking>> getBookings() async {
    try {
      final response = await _httpClient
          .get(_config.bookingsUri)
          .timeout(_config.timeout);

      if (response.statusCode != 200) {
        throw PlaceApiException(
          'Failed to load bookings from server',
          statusCode: response.statusCode,
        );
      }

      final decoded = json.decode(response.body);
      if (decoded is! List<dynamic>) {
        throw const PlaceApiException('Invalid booking response format');
      }

      return decoded
          .map((item) => Booking.fromJson(item as Map<String, dynamic>))
          .toList();
    } on PlaceApiException {
      rethrow;
    } catch (e) {
      throw PlaceApiException('Unable to fetch bookings: $e');
    }
  }

  @override
  Future<Booking> createBooking(CreateBookingRequest request) async {
    try {
      final response = await _httpClient
          .post(
            _config.bookingsUri,
            headers: const {'Content-Type': 'application/json'},
            body: json.encode(request.toJson()),
          )
          .timeout(_config.timeout);

      if (response.statusCode != 201 && response.statusCode != 200) {
        throw PlaceApiException(
          'Failed to create booking',
          statusCode: response.statusCode,
        );
      }

      final decoded = json.decode(response.body) as Map<String, dynamic>;
      return Booking.fromJson(decoded);
    } on PlaceApiException {
      rethrow;
    } catch (e) {
      throw PlaceApiException('Unable to create booking: $e');
    }
  }

  @override
  Future<void> cancelBooking(String bookingId) async {
    try {
      final response = await _httpClient
          .delete(_config.bookingByIdUri(bookingId))
          .timeout(_config.timeout);

      if (response.statusCode != 204 && response.statusCode != 200) {
        throw PlaceApiException(
          'Failed to cancel booking',
          statusCode: response.statusCode,
        );
      }
    } on PlaceApiException {
      rethrow;
    } catch (e) {
      throw PlaceApiException('Unable to cancel booking: $e');
    }
  }
}
