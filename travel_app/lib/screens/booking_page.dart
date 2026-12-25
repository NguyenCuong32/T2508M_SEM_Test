import 'dart:math';

import 'package:flutter/material.dart';

import '../models/travel_offer.dart';
import '../services/api_service.dart';

const _purple = Color(0xff6455c9);
const _title = TextStyle(
  fontWeight: FontWeight.bold,
  fontSize: 17,
  color: Color(0xff292344),
);

class BookingPage extends StatefulWidget {
  const BookingPage({
    super.key,
    required this.hotels,
    this.submit = ApiService.book,
  });
  final List<Hotel> hotels;
  final Future<int> Function(Map<String, dynamic>) submit;
  static void open(BuildContext context, List<Hotel> hotels) {
    if (hotels.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No hotels available here yet.')),
      );
      return;
    }
    Navigator.push(
      context,
      MaterialPageRoute<void>(builder: (_) => BookingPage(hotels: hotels)),
    );
  }

  @override
  State<BookingPage> createState() => _BookingPageState();
}

class _BookingPageState extends State<BookingPage> {
  late Hotel hotel = widget.hotels.first;
  final today = DateUtils.dateOnly(
    DateTime.now().toUtc().add(const Duration(hours: 7)),
  );
  late DateTime start = DateUtils.addDaysToDate(today, 1);
  late DateTime end = DateUtils.addDaysToDate(today, 2);
  int guests = 2;
  bool busy = false;
  int? confirmation;
  String? error;
  String? requestId;
  int get rooms => (guests + 1) ~/ 2;
  int get nights => DateTime.utc(
    end.year,
    end.month,
    end.day,
  ).difference(DateTime.utc(start.year, start.month, start.day)).inDays;
  int get total => nights * rooms * hotel.price;
  String date(DateTime day) => day.toIso8601String().split('T').first;
  String display(DateTime day) =>
      MaterialLocalizations.of(context).formatMediumDate(day);

  void change(VoidCallback edit) {
    setState(() {
      edit();
      requestId = null;
      error = null;
    });
  }

  Future<void> pick(bool arrival) async {
    final chosen = await showDatePicker(
      context: context,
      helpText: arrival ? 'Check-in' : 'Check-out',
      initialDate: arrival ? start : end,
      firstDate: arrival ? today : DateUtils.addDaysToDate(start, 1),
      lastDate: arrival
          ? DateUtils.addDaysToDate(today, 365)
          : DateUtils.addDaysToDate(start, 30),
    );
    if (chosen == null || !mounted) return;
    change(() {
      if (arrival) {
        final stay = nights;
        start = chosen;
        if (!end.isAfter(start) || nights > 30) {
          end = DateUtils.addDaysToDate(start, stay);
        }
      } else {
        end = chosen;
      }
    });
  }

  Future<void> confirm() async {
    if (busy || confirmation != null) return;
    setState(() {
      busy = true;
      error = null;
    });
    requestId ??=
        '${DateTime.now().microsecondsSinceEpoch}-${Random.secure().nextInt(1 << 30)}';
    try {
      final id = await widget.submit({
        'requestId': requestId,
        'hotelId': hotel.id,
        'checkIn': date(start),
        'checkOut': date(end),
        'guests': guests,
        'total': total,
      });
      if (mounted) setState(() => confirmation = id);
    } on FormatException catch (e) {
      if (mounted) setState(() => error = e.message);
    } catch (_) {
      if (mounted) {
        setState(
          () => error =
              'Could not verify your booking. Retry with the same details.',
        );
      }
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  Widget dateButton(bool arrival) => Expanded(
    child: OutlinedButton(
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      onPressed: () => pick(arrival),
      child: Column(
        children: [
          Text(
            arrival ? 'Check-in' : 'Check-out',
            style: const TextStyle(fontSize: 12, color: Colors.black54),
          ),
          const SizedBox(height: 4),
          Text(
            display(arrival ? start : end),
            style: const TextStyle(fontWeight: FontWeight.bold, color: _purple),
          ),
        ],
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final done = confirmation != null;
    return PopScope(
      canPop: !busy,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: Text(done ? 'Booking details' : 'Book a room'),
          backgroundColor: _purple,
          foregroundColor: Colors.white,
        ),
        body: SafeArea(
          child: AbsorbPointer(
            absorbing: busy,
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                if (done) ...[
                  const Icon(
                    Icons.check_circle_rounded,
                    size: 58,
                    color: Color(0xff109479),
                  ),
                  Text(
                    'Demo booking #$confirmation saved',
                    textAlign: TextAlign.center,
                    style: _title,
                  ),
                  const SizedBox(height: 16),
                ],
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Stack(
                    alignment: Alignment.bottomLeft,
                    children: [
                      Image.asset(
                        'assets/images/${hotel.image}',
                        height: 124,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                      const Positioned.fill(
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [Colors.transparent, Colors.black54],
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(14),
                        child: Text(
                          hotel.city,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 23,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                if (!done) ...[
                  const Text('Choose your stay', style: _title),
                  const SizedBox(height: 8),
                  for (final h in widget.hotels)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Material(
                        color: h == hotel
                            ? const Color(0xfff3f0ff)
                            : Colors.white,
                        shape: RoundedRectangleBorder(
                          side: BorderSide(
                            color: h == hotel
                                ? _purple
                                : const Color(0xffdedcea),
                          ),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(12),
                          onTap: () {
                            if (h != hotel) change(() => hotel = h);
                          },
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: Row(
                              children: [
                                Icon(
                                  h == hotel
                                      ? Icons.radio_button_checked
                                      : Icons.radio_button_off,
                                  color: _purple,
                                  size: 20,
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        h.name,
                                        style: _title.copyWith(fontSize: 15),
                                      ),
                                      Text(
                                        h.room,
                                        style: const TextStyle(
                                          color: Colors.black54,
                                          fontSize: 13,
                                        ),
                                      ),
                                      Text(
                                        '${h.formattedPrice} / room per night',
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w600,
                                          color: _purple,
                                          fontSize: 13,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const Icon(
                                  Icons.star_rounded,
                                  color: Colors.amber,
                                  size: 19,
                                ),
                                Text('${h.rating}'),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      dateButton(true),
                      const SizedBox(width: 10),
                      dateButton(false),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      const Expanded(child: Text('Guests', style: _title)),
                      IconButton(
                        tooltip: 'Remove guest',
                        onPressed: guests <= 1
                            ? null
                            : () => change(() => guests--),
                        icon: const Icon(Icons.remove_circle_outline),
                      ),
                      Text('$guests', style: _title),
                      IconButton(
                        tooltip: 'Add guest',
                        onPressed: guests >= 8
                            ? null
                            : () => change(() => guests++),
                        icon: const Icon(
                          Icons.add_circle_outline,
                          color: _purple,
                        ),
                      ),
                    ],
                  ),
                  const Text(
                    'Up to 2 guests per room',
                    style: TextStyle(color: Colors.black54, fontSize: 13),
                  ),
                ] else ...[
                  Text(hotel.name, style: _title),
                  Text(
                    '${hotel.room} · $guests guest${guests == 1 ? "" : "s"}',
                  ),
                  Text('${date(start)}  →  ${date(end)}'),
                ],
                const Divider(height: 28),
                Text(
                  '$rooms room${rooms == 1 ? "" : "s"} × $nights night${nights == 1 ? "" : "s"} × ${hotel.formattedPrice}',
                ),
                const SizedBox(height: 6),
                Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  children: [
                    const Text('Total', style: _title),
                    Text(
                      TravelOffer.formatPrice(total),
                      style: _title.copyWith(color: _purple, fontSize: 20),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                const Text(
                  'Demo only. No payment or real reservation.',
                  style: TextStyle(color: Colors.black54, fontSize: 13),
                ),
                if (error != null)
                  Text(error!, style: const TextStyle(color: Colors.red)),
                const SizedBox(height: 12),
                FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: _purple,
                    minimumSize: const Size.fromHeight(50),
                  ),
                  onPressed: busy
                      ? null
                      : done
                      ? () => Navigator.pop(context)
                      : confirm,
                  child: Text(
                    busy
                        ? 'Saving…'
                        : done
                        ? 'Done'
                        : 'Confirm booking',
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
