import '../models/flight.dart';
import 'api_service.dart';

class FlightService extends ApiService {
  FlightService({super.client, super.baseUrl});

  Future<List<Flight>> getAllFlight() =>
      getList('/api/flights/getAllFlight', Flight.fromJson);
}
