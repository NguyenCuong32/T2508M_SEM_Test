import 'package:flutter/material.dart';

import '../models/hotel.dart';
import '../services/hotel_service.dart';
import '../utils/format.dart';
import '../widgets/async_list_view.dart';

class HotelsPage extends StatelessWidget {
  const HotelsPage({super.key, required this.hotelService});

  final HotelService hotelService;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Hotels')),
      body: AsyncListView<Hotel>(
        load: hotelService.getAllHotel,
        errorMessage: 'Could not load hotels',
        emptyMessage: 'No hotels yet',
        builder: (hotels) => ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: hotels.length,
          itemBuilder: (context, index) => _HotelTile(hotel: hotels[index]),
        ),
      ),
    );
  }
}

class _HotelTile extends StatelessWidget {
  const _HotelTile({required this.hotel});

  final Hotel hotel;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: const Icon(Icons.hotel, color: Color(0xFFE07B45)),
        title: Text(hotel.name),
        subtitle: Text('${hotel.city} · ${'★' * hotel.stars}'),
        trailing: Text(formatVnd(hotel.pricePerNight)),
      ),
    );
  }
}
