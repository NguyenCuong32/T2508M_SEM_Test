import 'package:flutter/foundation.dart';

/// API endpoint configuration that adapts cleanly across Web, Android Emulator,
/// iOS Simulator, and desktop targets without importing `dart:io`.
class ApiConstants {
  const ApiConstants._();

  static String get baseUrl {
    if (kIsWeb) {
      return 'http://localhost:8080';
    }
    if (defaultTargetPlatform == TargetPlatform.android) {
      return 'http://10.0.2.2:8080';
    }
    return 'http://localhost:8080';
  }

  static const String getAllPlaceEndpoint = '/api/places/getAllPlace';
  static const String bookingsEndpoint = '/api/bookings';

  static String get getAllPlaceUrl => '$baseUrl$getAllPlaceEndpoint';
  static String get bookingsUrl => '$baseUrl$bookingsEndpoint';
}
