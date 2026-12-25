import 'package:flutter/material.dart';

import '../models/flight.dart';
import '../services/flight_service.dart';
import '../utils/format.dart';
import '../widgets/async_list_view.dart';

class FlightsPage extends StatelessWidget {
  const FlightsPage({super.key, required this.flightService});

  final FlightService flightService;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Flights')),
      body: AsyncListView<Flight>(
        load: flightService.getAllFlight,
        errorMessage: 'Could not load flights',
        emptyMessage: 'No flights yet',
        builder: (flights) => ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: flights.length,
          itemBuilder: (context, index) => _FlightTile(flight: flights[index]),
        ),
      ),
    );
  }
}

class _FlightTile extends StatelessWidget {
  const _FlightTile({required this.flight});

  final Flight flight;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: const Icon(Icons.flight, color: Color(0xFFD95A6B)),
        title: Text('${flight.origin} → ${flight.destination}'),
        subtitle: Text('${flight.airline} · ${flight.departureTime}'),
        trailing: Text(formatVnd(flight.price)),
      ),
    );
  }
}
