import 'package:flutter/material.dart';

import '../models/flight_model.dart';
import '../models/place_model.dart';
import '../models/trip_model.dart';
import '../services/flight_service.dart';

/// Flights search and booking page backed by `GET /api/flights/getAllFlight`.
class FlightsPage extends StatefulWidget {
  const FlightsPage({
    super.key,
    required this.onBookTrip,
    this.flightService,
  });

  final ValueChanged<TripBooking> onBookTrip;
  final FlightService? flightService;

  @override
  State<FlightsPage> createState() => _FlightsPageState();
}

class _FlightsPageState extends State<FlightsPage> {
  late final FlightService _flightService;
  final TextEditingController _searchController = TextEditingController();

  List<Flight> _flights = [];
  bool _isLoading = true;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _flightService = widget.flightService ?? FlightService();
    _fetchFlights();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _fetchFlights() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });
    try {
      final flights = await _flightService.getAllFlights();
      if (!mounted) {
        return;
      }
      setState(() {
        _flights = flights;
        _isLoading = false;
      });
    } catch (_) {
      if (!mounted) {
        return;
      }
      setState(() {
        _isLoading = false;
        _errorMessage = 'Could not load flights from server.';
      });
    }
  }

  List<Flight> get _filteredFlights {
    final query = _searchController.text.trim().toLowerCase();
    if (query.isEmpty) {
      return _flights;
    }
    return _flights.where((flight) {
      return flight.departureCity.toLowerCase().contains(query) ||
          flight.arrivalCity.toLowerCase().contains(query) ||
          flight.airline.toLowerCase().contains(query) ||
          flight.flightCode.toLowerCase().contains(query);
    }).toList();
  }

  void _bookFlight(Flight flight) {
    final booking = TripBooking(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      place: Place(
        id: flight.id,
        name: '${flight.departureCity} → ${flight.arrivalCity}',
        imageUrl:
            'https://images.unsplash.com/photo-1436491865332-7a61a109cc05?auto=format&fit=crop&w=800&q=80',
        rating: 4.8,
      ),
      checkInDate: DateTime.now().add(const Duration(days: 3)),
      guests: 1,
      category:
          '${flight.airline} (${flight.flightCode}) • \$${flight.price.toStringAsFixed(0)}',
    );
    widget.onBookTrip(booking);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Booked flight ${flight.flightCode} (${flight.departureCity} → ${flight.arrivalCity})!',
        ),
        backgroundColor: const Color(0xFF6357CC),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FC),
      appBar: AppBar(
        title: const Text(
          'Book Flights',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF6357CC),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const Center(
        child: CircularProgressIndicator(color: Color(0xFF6357CC)),
      );
    }

    if (_errorMessage != null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(_errorMessage!),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: _fetchFlights,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF6357CC),
                foregroundColor: Colors.white,
              ),
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    final flights = _filteredFlights;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: TextField(
              controller: _searchController,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                hintText: 'Search city or airline (e.g. Da Nang, VN 213)...',
                hintStyle: const TextStyle(
                  color: Color(0xFF7B7F87),
                  fontSize: 14,
                ),
                prefixIcon: const Icon(
                  Icons.flight_takeoff_rounded,
                  color: Color(0xFFF77777),
                ),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.close, size: 18),
                        onPressed: () {
                          _searchController.clear();
                          setState(() {});
                        },
                      )
                    : null,
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(vertical: 15),
              ),
            ),
          ),
        ),
        Expanded(
          child: RefreshIndicator(
            onRefresh: _fetchFlights,
            color: const Color(0xFF6357CC),
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 6, 16, 20),
              itemCount: flights.length,
              separatorBuilder: (_, _) => const SizedBox(height: 12),
              itemBuilder: (context, index) => _buildFlightCard(flights[index]),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildFlightCard(Flight flight) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFCE4E8),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(
                      Icons.flight_rounded,
                      color: Color(0xFFF77777),
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        flight.airline,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                          color: Color(0xFF1F2937),
                        ),
                      ),
                      Text(
                        flight.flightCode,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFF6B7280),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              Text(
                '\$${flight.price.toStringAsFixed(0)}',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF6357CC),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      flight.departureTime,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1F2937),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      flight.departureCity,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFF6B7280),
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                children: [
                  Text(
                    flight.duration,
                    style: const TextStyle(
                      fontSize: 11,
                      color: Color(0xFF6B7280),
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Row(
                    children: [
                      SizedBox(
                        width: 24,
                        child: Divider(color: Color(0xFFD1D5DB)),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 4),
                        child: Icon(
                          Icons.airplanemode_active,
                          size: 16,
                          color: Color(0xFF6357CC),
                        ),
                      ),
                      SizedBox(
                        width: 24,
                        child: Divider(color: Color(0xFFD1D5DB)),
                      ),
                    ],
                  ),
                  const Text(
                    'Direct',
                    style: TextStyle(
                      fontSize: 11,
                      color: Color(0xFF3EC8BC),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      flight.arrivalTime,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1F2937),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      flight.arrivalCity,
                      textAlign: TextAlign.end,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFF6B7280),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => _bookFlight(flight),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF6357CC),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text('Book Flight'),
            ),
          ),
        ],
      ),
    );
  }
}
