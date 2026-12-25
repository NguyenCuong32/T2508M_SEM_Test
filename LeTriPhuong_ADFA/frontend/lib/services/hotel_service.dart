import '../models/hotel.dart';
import 'api_service.dart';

class HotelService extends ApiService {
  HotelService({super.client, super.baseUrl});

  Future<List<Hotel>> getAllHotel() =>
      getList('/api/hotels/getAllHotel', Hotel.fromJson);
}
