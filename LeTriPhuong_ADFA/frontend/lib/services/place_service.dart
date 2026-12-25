import '../models/place.dart';
import 'api_service.dart';

/// Loads destinations from the backend.
class PlaceService extends ApiService {
  PlaceService({super.client, super.baseUrl});

  Future<List<Place>> getAllPlace() async {
    final places = await getList('/api/places/getAllPlace', Place.fromJson);
    return [
      for (final place in places)
        place.copyWith(imageUrl: baseUrl.resolve(place.imageUrl).toString()),
    ];
  }
}
