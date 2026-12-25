import 'package:flutter/material.dart';

import '../models/hotel_model.dart';
import '../models/place_model.dart';
import '../models/trip_model.dart';
import '../services/hotel_service.dart';

/// Hotels listing page backed by `GET /api/hotels/getAllHotel`.
class HotelsPage extends StatefulWidget {
  const HotelsPage({
    super.key,
    required this.onBookTrip,
    this.hotelService,
  });

  final ValueChanged<TripBooking> onBookTrip;
  final HotelService? hotelService;

  @override
  State<HotelsPage> createState() => _HotelsPageState();
}

class _HotelsPageState extends State<HotelsPage> {
  late final HotelService _hotelService;
  List<Hotel> _hotels = [];
  bool _isLoading = true;
  String? _errorMessage;
  String _selectedLocation = 'All';

  @override
  void initState() {
    super.initState();
    _hotelService = widget.hotelService ?? HotelService();
    _fetchHotels();
  }

  Future<void> _fetchHotels() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });
    try {
      final hotels = await _hotelService.getAllHotels();
      if (!mounted) {
        return;
      }
      setState(() {
        _hotels = hotels;
        _isLoading = false;
      });
    } catch (_) {
      if (!mounted) {
        return;
      }
      setState(() {
        _isLoading = false;
        _errorMessage = 'Could not load hotels from server.';
      });
    }
  }

  List<String> get _locations {
    final set = <String>{'All'};
    for (final hotel in _hotels) {
      set.add(hotel.location);
    }
    return set.toList();
  }

  List<Hotel> get _filteredHotels {
    if (_selectedLocation == 'All') {
      return _hotels;
    }
    return _hotels
        .where((hotel) => hotel.location == _selectedLocation)
        .toList();
  }

  void _bookHotel(Hotel hotel) {
    final booking = TripBooking(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      place: Place(
        id: hotel.id,
        name: hotel.name,
        imageUrl: hotel.imageUrl,
        rating: hotel.rating,
      ),
      checkInDate: DateTime.now().add(const Duration(days: 5)),
      guests: 2,
      category: 'Hotel • \$${hotel.pricePerNight.toStringAsFixed(0)}/night',
    );
    widget.onBookTrip(booking);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Booked ${hotel.name}! Check your Trips tab.'),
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
          'Hotels & Resorts',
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
              onPressed: _fetchHotels,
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

    final hotels = _filteredHotels;

    return Column(
      children: [
        SizedBox(
          height: 54,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            children: _locations.map((loc) {
              final selected = _selectedLocation == loc;
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: ChoiceChip(
                  label: Text(loc),
                  selected: selected,
                  selectedColor: const Color(0xFFFE9C5E),
                  backgroundColor: Colors.white,
                  labelStyle: TextStyle(
                    color: selected ? Colors.white : const Color(0xFF4B5563),
                    fontWeight: FontWeight.w600,
                  ),
                  onSelected: (_) {
                    setState(() {
                      _selectedLocation = loc;
                    });
                  },
                ),
              );
            }).toList(),
          ),
        ),
        Expanded(
          child: RefreshIndicator(
            onRefresh: _fetchHotels,
            color: const Color(0xFF6357CC),
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 6, 16, 20),
              itemCount: hotels.length,
              separatorBuilder: (_, _) => const SizedBox(height: 14),
              itemBuilder: (context, index) {
                final hotel = hotels[index];
                return _buildHotelCard(hotel);
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHotelCard(Hotel hotel) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              SizedBox(
                height: 160,
                width: double.infinity,
                child: Image.network(
                  hotel.imageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    color: const Color(0xFFFEECDF),
                    alignment: Alignment.center,
                    child: const Icon(
                      Icons.apartment_rounded,
                      size: 48,
                      color: Color(0xFFFE9C5E),
                    ),
                  ),
                ),
              ),
              Positioned(
                top: 12,
                right: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.9),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.star,
                        color: Color(0xFFFFC107),
                        size: 16,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        hotel.rating.toStringAsFixed(1),
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  hotel.name,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1F2937),
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(
                      Icons.location_on_rounded,
                      size: 15,
                      color: Color(0xFFFE9C5E),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      hotel.location,
                      style: const TextStyle(
                        fontSize: 13,
                        color: Color(0xFF6B7280),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  hotel.amenities,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF6357CC),
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: '\$${hotel.pricePerNight.toStringAsFixed(0)}',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF1F2937),
                            ),
                          ),
                          const TextSpan(
                            text: ' / night',
                            style: TextStyle(
                              fontSize: 12,
                              color: Color(0xFF6B7280),
                            ),
                          ),
                        ],
                      ),
                    ),
                    ElevatedButton(
                      onPressed: () => _bookHotel(hotel),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF6357CC),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text('Book Room'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
