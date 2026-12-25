import 'package:flutter/material.dart';

import '../models/flight_model.dart';
import '../models/hotel_model.dart';
import '../models/place_model.dart';
import '../models/trip_model.dart';

/// Opens a detailed hotel room booking bottom sheet.
Future<void> showHotelBookingSheet({
  required BuildContext context,
  required Hotel hotel,
  required ValueChanged<TripBooking> onConfirm,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (context) => _HotelBookingSheet(
      hotel: hotel,
      onConfirm: onConfirm,
    ),
  );
}

/// Opens a detailed flight booking bottom sheet.
Future<void> showFlightBookingSheet({
  required BuildContext context,
  required Flight flight,
  required ValueChanged<TripBooking> onConfirm,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (context) => _FlightBookingSheet(
      flight: flight,
      onConfirm: onConfirm,
    ),
  );
}

String _formatDate(DateTime date) {
  final day = date.day.toString().padLeft(2, '0');
  final month = date.month.toString().padLeft(2, '0');
  return '$day/$month/${date.year}';
}

String _generateBookingCode() {
  final suffix = (DateTime.now().millisecondsSinceEpoch % 9000 + 1000);
  return 'TASC-$suffix';
}

class _HotelBookingSheet extends StatefulWidget {
  const _HotelBookingSheet({
    required this.hotel,
    required this.onConfirm,
  });

  final Hotel hotel;
  final ValueChanged<TripBooking> onConfirm;

  @override
  State<_HotelBookingSheet> createState() => _HotelBookingSheetState();
}

class _HotelBookingSheetState extends State<_HotelBookingSheet> {
  String _roomType = 'Standard';
  DateTime _checkInDate = DateTime.now().add(const Duration(days: 3));
  int _nights = 2;
  int _rooms = 1;
  int _guests = 2;
  final Set<String> _specialRequests = {'High floor'};

  static const Map<String, double> _roomMultipliers = {
    'Standard': 1.0,
    'Deluxe': 1.25,
    'Suite': 1.6,
  };

  double get _nightlyRate =>
      widget.hotel.pricePerNight * (_roomMultipliers[_roomType] ?? 1.0);

  double get _roomSubtotal => _nightlyRate * _nights * _rooms;
  double get _taxes => _roomSubtotal * 0.10;
  double get _totalPrice => _roomSubtotal + _taxes;

  DateTime get _checkOutDate => _checkInDate.add(Duration(days: _nights));

  Future<void> _pickCheckInDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _checkInDate,
      firstDate: now,
      lastDate: now.add(const Duration(days: 365)),
    );
    if (picked != null) {
      setState(() {
        _checkInDate = picked;
      });
    }
  }

  void _submitBooking() {
    final code = _generateBookingCode();
    final requestText = _specialRequests.isEmpty
        ? ''
        : ' • ${_specialRequests.join(', ')}';

    final booking = TripBooking(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      bookingCode: code,
      place: Place(
        id: widget.hotel.id,
        name: widget.hotel.name,
        imageUrl: widget.hotel.imageUrl,
        rating: widget.hotel.rating,
      ),
      checkInDate: _checkInDate,
      guests: _guests,
      category: 'Hotel • $_roomType Room',
      details:
          '$_nights night(s), $_rooms room(s) • Out: ${_formatDate(_checkOutDate)}$requestText',
      totalPrice: _totalPrice,
    );

    widget.onConfirm(booking);
    Navigator.of(context).pop();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Booking confirmed ($code) for ${widget.hotel.name} • \$${_totalPrice.toStringAsFixed(0)}',
        ),
        backgroundColor: const Color(0xFF6357CC),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final hotel = widget.hotel;

    return DraggableScrollableSheet(
      initialChildSize: 0.86,
      minChildSize: 0.55,
      maxChildSize: 0.94,
      builder: (context, scrollController) {
        return Container(
          decoration: const BoxDecoration(
            color: Color(0xFFF8F9FC),
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Column(
            children: [
              const SizedBox(height: 10),
              Container(
                width: 44,
                height: 4,
                decoration: BoxDecoration(
                  color: const Color(0xFFD1D5DB),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              Expanded(
                child: ListView(
                  controller: scrollController,
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
                  children: [
                    // Hotel header summary
                    Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.network(
                            hotel.imageUrl,
                            width: 78,
                            height: 78,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) =>
                                Container(
                                  width: 78,
                                  height: 78,
                                  color: const Color(0xFFFEECDF),
                                  child: const Icon(
                                    Icons.apartment_rounded,
                                    color: Color(0xFFFE9C5E),
                                  ),
                                ),
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                hotel.name,
                                style: const TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF1F2937),
                                ),
                              ),
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  const Icon(
                                    Icons.location_on_rounded,
                                    size: 14,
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
                                  const SizedBox(width: 10),
                                  const Icon(
                                    Icons.star,
                                    size: 14,
                                    color: Color(0xFFFFC107),
                                  ),
                                  const SizedBox(width: 3),
                                  Text(
                                    hotel.rating.toStringAsFixed(1),
                                    style: const TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Text(
                                hotel.amenities,
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Color(0xFF6357CC),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Room Type Selection
                    const Text(
                      'Select Room Type',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1F2937),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: _roomMultipliers.keys.map((type) {
                        final selected = _roomType == type;
                        final rate =
                            hotel.pricePerNight * _roomMultipliers[type]!;
                        return Expanded(
                          child: GestureDetector(
                            onTap: () => setState(() => _roomType = type),
                            child: Container(
                              margin: EdgeInsets.only(
                                right: type == 'Suite' ? 0 : 8,
                              ),
                              padding: const EdgeInsets.symmetric(
                                vertical: 10,
                                horizontal: 8,
                              ),
                              decoration: BoxDecoration(
                                color: selected
                                    ? const Color(0xFFEDE9FE)
                                    : Colors.white,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: selected
                                      ? const Color(0xFF6357CC)
                                      : const Color(0xFFE5E7EB),
                                  width: selected ? 1.5 : 1,
                                ),
                              ),
                              child: Column(
                                children: [
                                  Text(
                                    type,
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 13,
                                      color: selected
                                          ? const Color(0xFF6357CC)
                                          : const Color(0xFF374151),
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    '\$${rate.toStringAsFixed(0)}/nt',
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: Color(0xFF6B7280),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 18),

                    // Stay Dates & Guests Card
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Check-in',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Color(0xFF6B7280),
                                    ),
                                  ),
                                  Text(
                                    _formatDate(_checkInDate),
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 15,
                                    ),
                                  ),
                                ],
                              ),
                              const Icon(
                                Icons.arrow_forward_rounded,
                                size: 18,
                                color: Color(0xFF9CA3AF),
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Check-out',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Color(0xFF6B7280),
                                    ),
                                  ),
                                  Text(
                                    _formatDate(_checkOutDate),
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 15,
                                    ),
                                  ),
                                ],
                              ),
                              TextButton(
                                onPressed: _pickCheckInDate,
                                child: const Text('Change'),
                              ),
                            ],
                          ),
                          const Divider(),
                          _buildStepperRow(
                            label: 'Nights',
                            value: _nights,
                            onDecrement: _nights > 1
                                ? () => setState(() => _nights--)
                                : null,
                            onIncrement: _nights < 14
                                ? () => setState(() => _nights++)
                                : null,
                          ),
                          _buildStepperRow(
                            label: 'Rooms',
                            value: _rooms,
                            onDecrement: _rooms > 1
                                ? () => setState(() => _rooms--)
                                : null,
                            onIncrement: _rooms < 4
                                ? () => setState(() => _rooms++)
                                : null,
                          ),
                          _buildStepperRow(
                            label: 'Guests',
                            value: _guests,
                            onDecrement: _guests > 1
                                ? () => setState(() => _guests--)
                                : null,
                            onIncrement: _guests < 8
                                ? () => setState(() => _guests++)
                                : null,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),

                    // Special requests
                    const Text(
                      'Special Requests',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1F2937),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      children:
                          [
                            'High floor',
                            'Late check-in',
                            'Airport shuttle',
                            'Extra pillows',
                          ].map((req) {
                            final selected = _specialRequests.contains(req);
                            return FilterChip(
                              label: Text(req),
                              selected: selected,
                              selectedColor: const Color(0xFFEDE9FE),
                              checkmarkColor: const Color(0xFF6357CC),
                              labelStyle: TextStyle(
                                fontSize: 12,
                                color: selected
                                    ? const Color(0xFF6357CC)
                                    : const Color(0xFF4B5563),
                              ),
                              onSelected: (value) {
                                setState(() {
                                  if (value) {
                                    _specialRequests.add(req);
                                  } else {
                                    _specialRequests.remove(req);
                                  }
                                });
                              },
                            );
                          }).toList(),
                    ),
                    const SizedBox(height: 18),

                    // Price Breakdown
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Column(
                        children: [
                          _buildPriceRow(
                            '\$${_nightlyRate.toStringAsFixed(0)} × $_nights night(s) × $_rooms room(s)',
                            '\$${_roomSubtotal.toStringAsFixed(0)}',
                          ),
                          const SizedBox(height: 6),
                          _buildPriceRow(
                            'Taxes & service fee (10%)',
                            '\$${_taxes.toStringAsFixed(0)}',
                          ),
                          const Divider(height: 18),
                          _buildPriceRow(
                            'Total Payment',
                            '\$${_totalPrice.toStringAsFixed(0)}',
                            isTotal: true,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton.icon(
                        onPressed: _submitBooking,
                        icon: const Icon(Icons.check_circle_outline_rounded),
                        label: Text(
                          'Confirm Booking • \$${_totalPrice.toStringAsFixed(0)}',
                          style: const TextStyle(
                            fontSize: 15,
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
            ],
          ),
        );
      },
    );
  }
}

class _FlightBookingSheet extends StatefulWidget {
  const _FlightBookingSheet({
    required this.flight,
    required this.onConfirm,
  });

  final Flight flight;
  final ValueChanged<TripBooking> onConfirm;

  @override
  State<_FlightBookingSheet> createState() => _FlightBookingSheetState();
}

class _FlightBookingSheetState extends State<_FlightBookingSheet> {
  String _cabinClass = 'Economy';
  String _seatPref = 'Window';
  DateTime _departureDate = DateTime.now().add(const Duration(days: 4));
  int _passengers = 1;
  bool _extraBaggage = false;

  static const Map<String, double> _cabinMultipliers = {
    'Economy': 1.0,
    'Business': 1.6,
    'First': 2.2,
  };

  double get _ticketPrice =>
      widget.flight.price * (_cabinMultipliers[_cabinClass] ?? 1.0);
  double get _ticketsSubtotal => _ticketPrice * _passengers;
  double get _baggageFee => _extraBaggage ? 18.0 * _passengers : 0.0;
  double get _airportTax => 12.0 * _passengers;
  double get _totalPrice => _ticketsSubtotal + _baggageFee + _airportTax;

  Future<void> _pickDepartureDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _departureDate,
      firstDate: now,
      lastDate: now.add(const Duration(days: 365)),
    );
    if (picked != null) {
      setState(() {
        _departureDate = picked;
      });
    }
  }

  void _submitBooking() {
    final flight = widget.flight;
    final code = _generateBookingCode();
    final bagText = _extraBaggage ? ' • +20kg Baggage' : ' • 7kg Carry-on';

    final booking = TripBooking(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      bookingCode: code,
      place: Place(
        id: flight.id,
        name: '${flight.departureCity} → ${flight.arrivalCity}',
        imageUrl:
            'https://images.unsplash.com/photo-1436491865332-7a61a109cc05?auto=format&fit=crop&w=800&q=80',
        rating: 4.8,
      ),
      checkInDate: _departureDate,
      guests: _passengers,
      category: '${flight.airline} (${flight.flightCode}) • $_cabinClass',
      details:
          '${flight.departureTime} - ${flight.arrivalTime} (${flight.duration}) • $_seatPref seat$bagText',
      totalPrice: _totalPrice,
    );

    widget.onConfirm(booking);
    Navigator.of(context).pop();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Flight booked ($code) • ${flight.flightCode} • \$${_totalPrice.toStringAsFixed(0)}',
        ),
        backgroundColor: const Color(0xFF6357CC),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final flight = widget.flight;

    return DraggableScrollableSheet(
      initialChildSize: 0.84,
      minChildSize: 0.55,
      maxChildSize: 0.94,
      builder: (context, scrollController) {
        return Container(
          decoration: const BoxDecoration(
            color: Color(0xFFF8F9FC),
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Column(
            children: [
              const SizedBox(height: 10),
              Container(
                width: 44,
                height: 4,
                decoration: BoxDecoration(
                  color: const Color(0xFFD1D5DB),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              Expanded(
                child: ListView(
                  controller: scrollController,
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
                  children: [
                    // Flight summary banner
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF8F67E8), Color(0xFF6357CC)],
                        ),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                '${flight.airline} • ${flight.flightCode}',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 3,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white24,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  flight.duration,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 14),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    flight.departureTime,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 22,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    flight.departureCity,
                                    style: const TextStyle(
                                      color: Colors.white70,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                              const Icon(
                                Icons.flight_takeoff_rounded,
                                color: Colors.white,
                                size: 26,
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(
                                    flight.arrivalTime,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 22,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    flight.arrivalCity,
                                    style: const TextStyle(
                                      color: Colors.white70,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Cabin class
                    const Text(
                      'Select Cabin Class',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1F2937),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: _cabinMultipliers.keys.map((cabin) {
                        final selected = _cabinClass == cabin;
                        final price =
                            flight.price * _cabinMultipliers[cabin]!;
                        return Expanded(
                          child: GestureDetector(
                            onTap: () => setState(() => _cabinClass = cabin),
                            child: Container(
                              margin: EdgeInsets.only(
                                right: cabin == 'First' ? 0 : 8,
                              ),
                              padding: const EdgeInsets.symmetric(
                                vertical: 10,
                                horizontal: 8,
                              ),
                              decoration: BoxDecoration(
                                color: selected
                                    ? const Color(0xFFEDE9FE)
                                    : Colors.white,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: selected
                                      ? const Color(0xFF6357CC)
                                      : const Color(0xFFE5E7EB),
                                  width: selected ? 1.5 : 1,
                                ),
                              ),
                              child: Column(
                                children: [
                                  Text(
                                    cabin,
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 13,
                                      color: selected
                                          ? const Color(0xFF6357CC)
                                          : const Color(0xFF374151),
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    '\$${price.toStringAsFixed(0)}',
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: Color(0xFF6B7280),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 18),

                    // Date, Passengers & Baggage
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Departure Date',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Color(0xFF6B7280),
                                    ),
                                  ),
                                  Text(
                                    _formatDate(_departureDate),
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 15,
                                    ),
                                  ),
                                ],
                              ),
                              TextButton(
                                onPressed: _pickDepartureDate,
                                child: const Text('Change'),
                              ),
                            ],
                          ),
                          const Divider(),
                          _buildStepperRow(
                            label: 'Passengers',
                            value: _passengers,
                            onDecrement: _passengers > 1
                                ? () => setState(() => _passengers--)
                                : null,
                            onIncrement: _passengers < 6
                                ? () => setState(() => _passengers++)
                                : null,
                          ),
                          const Divider(),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Checked Baggage (+20kg)',
                                    style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 14,
                                    ),
                                  ),
                                  Text(
                                    '+\$18 per passenger',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Color(0xFF6B7280),
                                    ),
                                  ),
                                ],
                              ),
                              Switch(
                                value: _extraBaggage,
                                activeThumbColor: const Color(0xFF6357CC),
                                onChanged: (value) {
                                  setState(() {
                                    _extraBaggage = value;
                                  });
                                },
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Seat preference
                    const Text(
                      'Seat Preference',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1F2937),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      children: ['Window', 'Aisle', 'Extra Legroom'].map((
                        seat,
                      ) {
                        final selected = _seatPref == seat;
                        return ChoiceChip(
                          label: Text(seat),
                          selected: selected,
                          selectedColor: const Color(0xFFEDE9FE),
                          labelStyle: TextStyle(
                            color: selected
                                ? const Color(0xFF6357CC)
                                : const Color(0xFF4B5563),
                            fontWeight: selected
                                ? FontWeight.w600
                                : FontWeight.normal,
                          ),
                          onSelected: (_) => setState(() => _seatPref = seat),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 18),

                    // Price Breakdown
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Column(
                        children: [
                          _buildPriceRow(
                            '$_cabinClass × $_passengers passenger(s)',
                            '\$${_ticketsSubtotal.toStringAsFixed(0)}',
                          ),
                          if (_extraBaggage) ...[
                            const SizedBox(height: 6),
                            _buildPriceRow(
                              'Checked Baggage (+20kg)',
                              '\$${_baggageFee.toStringAsFixed(0)}',
                            ),
                          ],
                          const SizedBox(height: 6),
                          _buildPriceRow(
                            'Airport taxes & fees',
                            '\$${_airportTax.toStringAsFixed(0)}',
                          ),
                          const Divider(height: 18),
                          _buildPriceRow(
                            'Total Payment',
                            '\$${_totalPrice.toStringAsFixed(0)}',
                            isTotal: true,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton.icon(
                        onPressed: _submitBooking,
                        icon: const Icon(Icons.confirmation_number_outlined),
                        label: Text(
                          'Confirm Flight • \$${_totalPrice.toStringAsFixed(0)}',
                          style: const TextStyle(
                            fontSize: 15,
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
            ],
          ),
        );
      },
    );
  }
}

Widget _buildStepperRow({
  required String label,
  required int value,
  required VoidCallback? onDecrement,
  required VoidCallback? onIncrement,
}) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Color(0xFF1F2937),
          ),
        ),
        Row(
          children: [
            IconButton(
              icon: const Icon(Icons.remove_circle_outline, size: 22),
              color: const Color(0xFF6357CC),
              onPressed: onDecrement,
            ),
            SizedBox(
              width: 26,
              child: Text(
                '$value',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                ),
              ),
            ),
            IconButton(
              icon: const Icon(Icons.add_circle_outline, size: 22),
              color: const Color(0xFF6357CC),
              onPressed: onIncrement,
            ),
          ],
        ),
      ],
    ),
  );
}

Widget _buildPriceRow(String label, String amount, {bool isTotal = false}) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(
        label,
        style: TextStyle(
          fontSize: isTotal ? 15 : 13,
          fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
          color: isTotal ? const Color(0xFF1F2937) : const Color(0xFF6B7280),
        ),
      ),
      Text(
        amount,
        style: TextStyle(
          fontSize: isTotal ? 18 : 13,
          fontWeight: FontWeight.bold,
          color: isTotal ? const Color(0xFF6357CC) : const Color(0xFF1F2937),
        ),
      ),
    ],
  );
}
