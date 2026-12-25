import 'dart:convert';

import 'package:http/http.dart' as http;

import '../core/constants/api_constants.dart';
import '../models/booking.dart';

/// Service for creating flight bookings and retrieving booking history.
class BookingService {
  BookingService({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;

  Future<Booking> createBooking({
    required int placeId,
    required String passengerName,
    required String passengerEmail,
    required String passengerPhone,
    required String seatNumber,
    required bool extraBaggage,
    required String paymentMethod,
  }) async {
    final uri = Uri.parse(ApiConstants.bookingsUrl);
    final response = await _client
        .post(
          uri,
          headers: const {
            'Content-Type': 'application/json',
            'Accept': 'application/json',
          },
          body: jsonEncode({
            'placeId': placeId,
            'passengerName': passengerName,
            'passengerEmail': passengerEmail,
            'passengerPhone': passengerPhone,
            'seatNumber': seatNumber,
            'extraBaggage': extraBaggage,
            'paymentMethod': paymentMethod,
          }),
        )
        .timeout(const Duration(seconds: 10));

    if (response.statusCode != 200 && response.statusCode != 201) {
      String message = 'Đặt vé thất bại (HTTP ${response.statusCode}).';
      try {
        final errorBody = jsonDecode(utf8.decode(response.bodyBytes));
        if (errorBody is Map<String, dynamic> && errorBody['message'] is String) {
          message = errorBody['message'] as String;
        }
      } catch (_) {}
      throw Exception(message);
    }

    final decoded = jsonDecode(utf8.decode(response.bodyBytes));
    if (decoded is! Map<String, dynamic>) {
      throw const FormatException('Dữ liệu vé trả về không hợp lệ.');
    }
    return Booking.fromJson(decoded);
  }

  Future<List<Booking>> getAllBookings() async {
    final uri = Uri.parse(ApiConstants.bookingsUrl);
    final response = await _client
        .get(
          uri,
          headers: const {'Accept': 'application/json'},
        )
        .timeout(const Duration(seconds: 10));

    if (response.statusCode != 200) {
      throw Exception(
        'Không thể tải danh sách vé (HTTP ${response.statusCode}).',
      );
    }

    final decoded = jsonDecode(utf8.decode(response.bodyBytes));
    if (decoded is! List<dynamic>) {
      throw const FormatException('Dữ liệu danh sách vé không hợp lệ.');
    }

    return decoded
        .whereType<Map<String, dynamic>>()
        .map(Booking.fromJson)
        .toList();
  }
}
