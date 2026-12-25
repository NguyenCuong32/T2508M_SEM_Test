import '../models/place.dart';

/// Repository contract for fetching destinations (ISP & DIP).
abstract interface class IPlaceRepository {
  Future<List<Place>> getAllPlace();
}
