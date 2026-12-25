import 'dart:math';

import 'package:flutter/material.dart';

import '../models/travel_offer.dart';
import '../services/api_service.dart';

const _purple = Color(0xff6455c9);
const _heading = TextStyle(
  fontWeight: FontWeight.bold,
  fontSize: 18,
  color: Color(0xff292344),
);

class FlightBookingPage extends StatefulWidget {
  const FlightBookingPage({
    super.key,
    required this.flight,
    this.submit = ApiService.bookFlight,
  });
  final Flight flight;
  final Future<int> Function(Map<String, dynamic>) submit;
  @override
  State<FlightBookingPage> createState() => _FlightBookingPageState();
}

class _FlightBookingPageState extends State<FlightBookingPage> {
  Flight get flight => widget.flight;
  DateTime get localNow => DateTime.now().toUtc().add(const Duration(hours: 7));
  DateTime get today => DateUtils.dateOnly(localNow);
  late DateTime date = DateUtils.addDaysToDate(today, 1);
  int passengers = 1;
  String? requestId;
  String? error;
  int? confirmation;
  bool busy = false;
  bool get done => confirmation != null;
  int get total => passengers * flight.price;
  String get day => date.toIso8601String().split('T').first;

  void update(VoidCallback edit) {
    setState(() {
      edit();
      requestId = null;
      error = null;
    });
  }

  Future<void> chooseDate() async {
    final now = localNow;
    final parts = flight.departure.split(':');
    final first = DateUtils.addDaysToDate(
      today,
      now.hour * 60 + now.minute >=
              int.parse(parts.first) * 60 + int.parse(parts.last)
          ? 1
          : 0,
    );
    final picked = await showDatePicker(
      context: context,
      helpText: 'Departure date',
      initialDate: date.isBefore(first) ? first : date,
      firstDate: first,
      lastDate: DateUtils.addDaysToDate(today, 365),
    );
    if (mounted && picked != null && picked != date) {
      update(() => date = picked);
    }
  }

  Future<void> confirm() async {
    if (done || busy) return;
    setState(() {
      busy = true;
      error = null;
    });
    requestId ??=
        '${DateTime.now().microsecondsSinceEpoch}-${Random.secure().nextInt(1 << 30)}';
    try {
      final id = await widget.submit({
        'requestId': requestId,
        'flightId': flight.id,
        'travelDate': day,
        'passengers': passengers,
        'total': total,
      });
      if (mounted) setState(() => confirmation = id);
    } on FormatException catch (e) {
      if (mounted) setState(() => error = e.message);
    } catch (_) {
      if (mounted) {
        setState(
          () => error =
              'Could not verify your ticket. Retry with the same details.',
        );
      }
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  Widget endpoint(String city, String time) => Expanded(
    child: Column(
      children: [
        Text(time, style: _heading.copyWith(fontSize: 22)),
        Text(city, textAlign: TextAlign.center),
      ],
    ),
  );
  @override
  Widget build(BuildContext context) => PopScope(
    canPop: !busy,
    child: Scaffold(
      backgroundColor: const Color(0xfff8f7fc),
      appBar: AppBar(
        backgroundColor: _purple,
        foregroundColor: Colors.white,
        title: Text(done ? 'Ticket details' : 'Book a flight'),
      ),
      body: SafeArea(
        child: AbsorbPointer(
          absorbing: busy,
          child: ListView(
            padding: const EdgeInsets.all(18),
            children: [
              if (done) ...[
                const Icon(
                  Icons.check_circle_rounded,
                  color: Color(0xff118668),
                  size: 54,
                ),
                Text(
                  'Demo ticket #$confirmation saved',
                  textAlign: TextAlign.center,
                  style: _heading,
                ),
                const SizedBox(height: 18),
              ],
              Material(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                clipBehavior: Clip.antiAlias,
                child: Column(
                  children: [
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      color: const Color(0xffebe7ff),
                      child: Text(
                        '${flight.code}   ·   One way to ${flight.destination}',
                        style: _heading.copyWith(color: _purple, fontSize: 16),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              endpoint(flight.from, flight.departure),
                              Expanded(
                                child: Column(
                                  children: [
                                    const Icon(
                                      Icons.flight_takeoff,
                                      color: _purple,
                                      size: 28,
                                    ),
                                    Text(
                                      flight.duration,
                                      style: const TextStyle(fontSize: 12),
                                    ),
                                  ],
                                ),
                              ),
                              endpoint(flight.to, flight.arrival),
                            ],
                          ),
                          if (flight.needsTransfer)
                            Padding(
                              padding: const EdgeInsets.only(top: 14),
                              child: Text(
                                'This flight ends in ${flight.to}. Travel to ${flight.destination} is not included.',
                                style: const TextStyle(
                                  color: Color(0xff81550a),
                                  fontSize: 13,
                                ),
                              ),
                            ),
                          const Divider(height: 30),
                          ListTile(
                            contentPadding: EdgeInsets.zero,
                            leading: const Icon(
                              Icons.calendar_month_outlined,
                              color: _purple,
                            ),
                            title: const Text('Departure date'),
                            subtitle: Text(day, style: _heading),
                            trailing: done
                                ? null
                                : const Icon(
                                    Icons.edit_outlined,
                                    color: _purple,
                                  ),
                            onTap: done ? null : chooseDate,
                          ),
                          Row(
                            children: [
                              const Expanded(
                                child: Text('Passengers', style: _heading),
                              ),
                              if (!done)
                                IconButton(
                                  tooltip: 'Remove passenger',
                                  icon: const Icon(Icons.remove_circle_outline),
                                  onPressed: passengers > 1
                                      ? () => update(() => passengers--)
                                      : null,
                                ),
                              Text('$passengers', style: _heading),
                              if (!done)
                                IconButton(
                                  tooltip: 'Add passenger',
                                  icon: const Icon(Icons.add_circle_outline),
                                  color: _purple,
                                  onPressed: passengers < 9
                                      ? () => update(() => passengers++)
                                      : null,
                                ),
                            ],
                          ),
                          const Divider(height: 30),
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              '$passengers × ${flight.formattedPrice}',
                            ),
                          ),
                          const SizedBox(height: 6),
                          SizedBox(
                            width: double.infinity,
                            child: Wrap(
                              alignment: WrapAlignment.spaceBetween,
                              children: [
                                const Text('Total', style: _heading),
                                Text(
                                  TravelOffer.formatPrice(total),
                                  style: _heading.copyWith(
                                    color: _purple,
                                    fontSize: 21,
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
              const SizedBox(height: 18),
              const Text(
                'Demo only. No payment or airline reservation.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Color(0xff605c70), fontSize: 13),
              ),
              if (error != null)
                Text(error!, style: const TextStyle(color: Colors.red)),
              const SizedBox(height: 14),
              FilledButton(
                onPressed: busy
                    ? null
                    : done
                    ? () => Navigator.pop(context)
                    : confirm,
                style: FilledButton.styleFrom(
                  backgroundColor: _purple,
                  minimumSize: const Size.fromHeight(52),
                ),
                child: Text(
                  busy
                      ? 'Saving…'
                      : done
                      ? 'Done'
                      : 'Confirm flight',
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
