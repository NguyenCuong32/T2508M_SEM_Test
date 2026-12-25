import 'package:flutter/material.dart';

import '../models/place_model.dart';
import '../models/trip_model.dart';

/// Detail page displaying full information for a selected [Place]
/// with favorite toggle and trip booking action.
class PlaceDetailPage extends StatefulWidget {
  const PlaceDetailPage({
    super.key,
    required this.place,
    required this.onToggleFavorite,
    required this.onBookTrip,
  });

  final Place place;
  final VoidCallback onToggleFavorite;
  final ValueChanged<TripBooking> onBookTrip;

  @override
  State<PlaceDetailPage> createState() => _PlaceDetailPageState();
}

class _PlaceDetailPageState extends State<PlaceDetailPage> {
  int _guests = 2;
  String _selectedType = 'Hotel + Flight';
  DateTime _selectedDate = DateTime.now().add(const Duration(days: 7));

  String _getDescription(String placeName) {
    switch (placeName.toLowerCase()) {
      case 'hoi an':
        return 'Famous for its lantern-lit Ancient Town, yellow heritage houses, tranquil riverside cafes, and tailor-made craftsmanship.';
      case 'sai gon':
        return 'Vietnam\'s vibrant southern metropolis blending French colonial landmarks, lively street food, and modern skyline views.';
      case 'da nang':
        return 'A coastal paradise known for My Khe Beach, the iconic Dragon Bridge, Marble Mountains, and Ba Na Hills.';
      case 'ha long':
        return 'A UNESCO World Heritage wonder featuring emerald waters and thousands of towering limestone karsts and caves.';
      case 'da lat':
        return 'The City of Eternal Spring in the Central Highlands, celebrated for pine forests, flower gardens, and cool mountain air.';
      case 'phu quoc':
        return 'A tropical island retreat offering powdery white-sand beaches, crystal-clear snorkeling reefs, and stunning sunsets.';
      default:
        return 'Discover scenic landscapes, authentic local cuisine, and unforgettable cultural experiences at this popular destination.';
    }
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: now,
      lastDate: now.add(const Duration(days: 365)),
    );
    if (picked != null) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  void _confirmBooking() {
    final booking = TripBooking(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      place: widget.place,
      checkInDate: _selectedDate,
      guests: _guests,
      category: _selectedType,
    );
    widget.onBookTrip(booking);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Booked $_selectedType trip to ${widget.place.name}!'),
        backgroundColor: const Color(0xFF6357CC),
        behavior: SnackBarBehavior.floating,
      ),
    );
    Navigator.of(context).pop();
  }

  String _formatDate(DateTime date) {
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    return '$day/$month/${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    final place = widget.place;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FC),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            backgroundColor: const Color(0xFF6357CC),
            leading: Padding(
              padding: const EdgeInsets.all(8),
              child: CircleAvatar(
                backgroundColor: Colors.black38,
                child: IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ),
            ),
            actions: [
              Padding(
                padding: const EdgeInsets.all(8),
                child: CircleAvatar(
                  backgroundColor: Colors.black38,
                  child: IconButton(
                    icon: Icon(
                      place.isFavorite
                          ? Icons.favorite
                          : Icons.favorite_border,
                      color: place.isFavorite
                          ? const Color(0xFFF44336)
                          : Colors.white,
                    ),
                    onPressed: () {
                      widget.onToggleFavorite();
                      setState(() {});
                    },
                  ),
                ),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    place.imageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Color(0xFF8F67E8), Color(0xFF6357CC)],
                          ),
                        ),
                        alignment: Alignment.center,
                        child: const Icon(
                          Icons.landscape_rounded,
                          size: 64,
                          color: Colors.white70,
                        ),
                      );
                    },
                  ),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withValues(alpha: 0.65),
                        ],
                        stops: const [0.5, 1.0],
                      ),
                    ),
                  ),
                  Positioned(
                    left: 20,
                    right: 20,
                    bottom: 20,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              place.name,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            const Row(
                              children: [
                                Icon(
                                  Icons.location_on_rounded,
                                  color: Colors.white70,
                                  size: 16,
                                ),
                                SizedBox(width: 4),
                                Text(
                                  'Vietnam',
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.9),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.star,
                                color: Color(0xFFFFC107),
                                size: 18,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                place.rating.toStringAsFixed(1),
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                  color: Color(0xFF1F2937),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Overview',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1F2937),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _getDescription(place.name),
                    style: const TextStyle(
                      fontSize: 14,
                      height: 1.55,
                      color: Color(0xFF4B5563),
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Plan Your Trip',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1F2937),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 10,
                    children: ['Hotels', 'Flights', 'Hotel + Flight'].map((
                      type,
                    ) {
                      final selected = _selectedType == type;
                      return ChoiceChip(
                        label: Text(type),
                        selected: selected,
                        selectedColor: const Color(0xFFEDE9FE),
                        labelStyle: TextStyle(
                          color: selected
                              ? const Color(0xFF6357CC)
                              : const Color(0xFF4B5563),
                          fontWeight: selected
                              ? FontWeight.w600
                              : FontWeight.w400,
                        ),
                        onSelected: (_) {
                          setState(() {
                            _selectedType = type;
                          });
                        },
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 16),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.04),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Material(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      clipBehavior: Clip.antiAlias,
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          children: [
                            ListTile(
                              contentPadding: EdgeInsets.zero,
                              leading: const Icon(
                                Icons.calendar_month_rounded,
                                color: Color(0xFF6357CC),
                              ),
                              title: const Text('Departure Date'),
                              subtitle: Text(_formatDate(_selectedDate)),
                              trailing: TextButton(
                                onPressed: _pickDate,
                                child: const Text('Change'),
                              ),
                            ),
                            const Divider(height: 1),
                            ListTile(
                              contentPadding: EdgeInsets.zero,
                              leading: const Icon(
                                Icons.people_alt_rounded,
                                color: Color(0xFF6357CC),
                              ),
                              title: const Text('Travelers'),
                              subtitle: Text('$_guests guest(s)'),
                              trailing: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  IconButton(
                                    icon: const Icon(
                                      Icons.remove_circle_outline,
                                    ),
                                    onPressed: _guests > 1
                                        ? () => setState(() => _guests--)
                                        : null,
                                  ),
                                  Text(
                                    '$_guests',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  IconButton(
                                    icon: const Icon(Icons.add_circle_outline),
                                    onPressed: _guests < 10
                                        ? () => setState(() => _guests++)
                                        : null,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 28),
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton.icon(
                      onPressed: _confirmBooking,
                      icon: const Icon(Icons.luggage_rounded),
                      label: const Text(
                        'Book This Trip',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF6357CC),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
