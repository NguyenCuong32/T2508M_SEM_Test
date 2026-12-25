import 'package:flutter/foundation.dart';
import '../controllers/booking_controller.dart';
import '../controllers/place_controller.dart';
import '../core/config/api_config.dart';
import '../repositories/booking_repository.dart';
import '../repositories/place_repository.dart';
import '../services/place_filter_service.dart';

/// Composition root assembling dependencies for the application (SRP & DIP).
class AppDependencies {
  final ApiConfig apiConfig;
  final PlaceController placeController;
  final BookingController bookingController;
  final ValueNotifier<bool> isUsingFallbackApi;

  AppDependencies._({
    required this.apiConfig,
    required this.placeController,
    required this.bookingController,
    required this.isUsingFallbackApi,
  });

  factory AppDependencies.create({
    ApiConfig? apiConfig,
    IPlaceRepository? placeRepository,
    IBookingRepository? bookingRepository,
  }) {
    final resolvedConfig = apiConfig ?? ApiConfig.defaultConfig();
    final fallbackNotifier = ValueNotifier<bool>(false);

    final IPlaceRepository resolvedPlaceRepo = placeRepository ??
        FallbackPlaceRepository(
          primary: ApiPlaceRepository(config: resolvedConfig),
          fallback: const MockPlaceRepository(),
          onFallback: (error) {
            fallbackNotifier.value = true;
            debugPrint(
              'Spring Boot API unavailable ($error). Falling back to MockPlaceRepository.',
            );
          },
        );

    final IBookingRepository resolvedBookingRepo = bookingRepository ??
        FallbackBookingRepository(
          primary: ApiBookingRepository(config: resolvedConfig),
          fallback: InMemoryBookingRepository(),
          onFallback: (error) {
            fallbackNotifier.value = true;
            debugPrint(
              'Spring Boot Booking API unavailable ($error). Falling back to InMemoryBookingRepository.',
            );
          },
        );

    return AppDependencies._(
      apiConfig: resolvedConfig,
      placeController: PlaceController(
        resolvedPlaceRepo,
        filterService: const DefaultPlaceFilterService(),
      ),
      bookingController: BookingController(resolvedBookingRepo),
      isUsingFallbackApi: fallbackNotifier,
    );
  }
}
