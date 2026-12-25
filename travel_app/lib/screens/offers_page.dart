import 'package:flutter/material.dart';

import '../models/travel_offer.dart';
import 'booking_page.dart';
import 'flight_booking_page.dart';

const _purple = Color(0xff6455c9);
const _bold = TextStyle(
  fontSize: 17,
  fontWeight: FontWeight.bold,
  color: Color(0xff292344),
);

class OffersPage extends StatefulWidget {
  const OffersPage({
    super.key,
    required this.hotels,
    required this.stays,
    required this.flights,
    this.destination,
  });
  final bool hotels;
  final List<Hotel> stays;
  final List<Flight> flights;
  final String? destination;
  @override
  State<OffersPage> createState() => _OffersPageState();
}

class _OffersPageState extends State<OffersPage> {
  bool byPrice = false;
  @override
  Widget build(BuildContext context) {
    final offers = <TravelOffer>[
      if (widget.hotels) ...widget.stays else ...widget.flights,
    ];
    if (byPrice) offers.sort((a, b) => a.price.compareTo(b.price));
    return Scaffold(
      backgroundColor: const Color(0xfff7f6fc),
      appBar: AppBar(
        title: Text(widget.hotels ? 'Hotels' : widget.destination ?? 'Flights'),
        foregroundColor: Colors.white,
        backgroundColor: _purple,
        surfaceTintColor: Colors.transparent,
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    widget.hotels
                        ? '${offers.length} stays'
                        : '${offers.length} flights · One way',
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
                FilterChip(
                  label: const Text('Lowest price'),
                  selected: byPrice,
                  onSelected: (value) => setState(() => byPrice = value),
                ),
              ],
            ),
            Padding(
              padding: EdgeInsets.only(top: 4, bottom: 16),
              child: Text(
                widget.hotels
                    ? 'Tap a hotel to make a demo booking.'
                    : 'Choose a departure to book a demo ticket.',
                style: TextStyle(fontSize: 13, color: Color(0xff655f77)),
              ),
            ),
            for (final offer in offers)
              Card(
                margin: const EdgeInsets.only(bottom: 14),
                color: Colors.white,
                elevation: 0,
                clipBehavior: Clip.antiAlias,
                shape: RoundedRectangleBorder(
                  side: const BorderSide(color: Color(0xffe6e2f1)),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: switch (offer) {
                  Hotel h => InkWell(
                    onTap: () => BookingPage.open(context, [h]),
                    child: _HotelCard(h),
                  ),
                  Flight f => InkWell(
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute<void>(
                        builder: (_) => FlightBookingPage(flight: f),
                      ),
                    ),
                    child: _FlightCard(f),
                  ),
                },
              ),
          ],
        ),
      ),
    );
  }
}

class _HotelCard extends StatelessWidget {
  const _HotelCard(this.hotel);
  final Hotel hotel;
  @override
  Widget build(BuildContext context) => Row(
    children: [
      Padding(
        padding: const EdgeInsets.all(10),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(11),
          child: Image.asset(
            'assets/images/${hotel.image}',
            width: MediaQuery.sizeOf(context).width * .25,
            height: 120,
            fit: BoxFit.cover,
            semanticLabel: hotel.city,
          ),
        ),
      ),
      Expanded(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(2, 12, 10, 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(hotel.name, style: _bold),
              const SizedBox(height: 4),
              Row(
                children: [
                  const Icon(
                    Icons.location_on_outlined,
                    size: 16,
                    color: _purple,
                  ),
                  Flexible(child: Text(hotel.city)),
                  const SizedBox(width: 10),
                  const Icon(Icons.star_rounded, color: Colors.amber, size: 18),
                  Text('${hotel.rating}'),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                hotel.room,
                style: const TextStyle(color: Colors.black54, fontSize: 13),
              ),
              const SizedBox(height: 10),
              _Price(hotel, 'night'),
            ],
          ),
        ),
      ),
    ],
  );
}

class _FlightCard extends StatelessWidget {
  const _FlightCard(this.flight);
  final Flight flight;
  Widget stop(String city, String time) => Expanded(
    child: Column(
      children: [
        Text(time, style: _bold.copyWith(fontSize: 21)),
        Text(city, textAlign: TextAlign.center),
      ],
    ),
  );
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.all(16),
    child: Column(
      children: [
        Row(
          children: [
            stop(flight.from, flight.departure),
            Expanded(
              child: Column(
                children: [
                  const Row(
                    children: [
                      Expanded(child: Divider()),
                      Icon(Icons.flight_takeoff, color: _purple),
                      Expanded(child: Divider()),
                    ],
                  ),
                  Text(
                    flight.duration,
                    style: const TextStyle(fontSize: 12, color: Colors.black54),
                  ),
                ],
              ),
            ),
            stop(flight.to, flight.arrival),
          ],
        ),
        if (flight.needsTransfer)
          Padding(
            padding: const EdgeInsets.only(top: 10),
            child: Text(
              'For ${flight.destination} · Transfer from ${flight.to} not included',
              textAlign: TextAlign.center,
              style: const TextStyle(color: _purple, fontSize: 13),
            ),
          ),
        const Divider(height: 26),
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          spacing: 18,
          runSpacing: 6,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(
              '${flight.code} · Nonstop',
              style: TextStyle(
                color: Color(0xff087e74),
                fontWeight: FontWeight.w600,
              ),
            ),
            _Price(flight, 'person'),
          ],
        ),
      ],
    ),
  );
}

class _Price extends StatelessWidget {
  const _Price(this.offer, this.unit);
  final TravelOffer offer;
  final String unit;
  @override
  Widget build(BuildContext context) => Wrap(
    crossAxisAlignment: WrapCrossAlignment.center,
    children: [
      Text(
        offer.formattedPrice,
        style: _bold.copyWith(color: _purple, fontSize: 16),
      ),
      Text(
        ' / $unit',
        style: const TextStyle(fontSize: 12, color: Colors.black54),
      ),
    ],
  );
}
