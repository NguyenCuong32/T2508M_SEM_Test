import 'package:material_ui/material_ui.dart';

import '../models/place.dart';
import '../services/place_service.dart';

class BookingPage extends StatefulWidget {
  const BookingPage(
      {required this.service, required this.initialType, super.key});

  final PlaceService service;
  final String initialType;

  @override
  State<BookingPage> createState() => _BookingPageState();
}

class _BookingPageState extends State<BookingPage> {
  late String _type;
  late Future<List<Place>> _places;
  Place? _selectedPlace;
  DateTime? _date;
  int _travelers = 1;

  @override
  void initState() {
    super.initState();
    _type = widget.initialType == 'Flights' ? 'Flights' : 'Hotels';
    _places = widget.service.getAllPlace();
  }

  @override
  Widget build(BuildContext context) => ListView(
        padding: const EdgeInsets.fromLTRB(24, 28, 24, 24),
        children: [
          const Text('Plan your trip',
              style: TextStyle(
                  color: Color(0xFF222239),
                  fontSize: 25,
                  fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          const Text('Choose your travel details to get started.',
              style: TextStyle(color: Color(0xFF85859A))),
          const SizedBox(height: 24),
          SegmentedButton<String>(
            segments: const [
              ButtonSegment(
                  value: 'Hotels',
                  label: Text('Hotels'),
                  icon: Icon(Icons.hotel)),
              ButtonSegment(
                  value: 'Flights',
                  label: Text('Flights'),
                  icon: Icon(Icons.flight)),
            ],
            selected: {_type},
            onSelectionChanged: (selected) =>
                setState(() => _type = selected.first),
          ),
          const SizedBox(height: 22),
          FutureBuilder<List<Place>>(
            future: _places,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const LinearProgressIndicator();
              }
              if (snapshot.hasError) {
                return const Text('Destinations are unavailable right now.');
              }
              final places = snapshot.data ?? const <Place>[];
              if (places.isEmpty) return const Text('Add a destination first.');
              _selectedPlace ??= places.first;
              return DropdownMenu<Place>(
                initialSelection: _selectedPlace,
                expandedInsets: EdgeInsets.zero,
                label: const Text('Destination'),
                leadingIcon: const Icon(Icons.place_outlined),
                dropdownMenuEntries: places
                    .map((place) => DropdownMenuEntry(
                        value: place, label: '${place.name}, ${place.country}'))
                    .toList(),
                onSelected: (place) => setState(() => _selectedPlace = place),
              );
            },
          ),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: _chooseDate,
            icon: const Icon(Icons.calendar_month_outlined),
            label: Text(
                _date == null ? 'Choose travel date' : _formatDate(_date!)),
            style: OutlinedButton.styleFrom(
              minimumSize: const Size.fromHeight(54),
              alignment: Alignment.centerLeft,
            ),
          ),
          const SizedBox(height: 16),
          Card(
            color: Colors.white,
            child: ListTile(
              leading: const Icon(Icons.people_outline),
              title: const Text('Travelers'),
              subtitle:
                  Text('$_travelers ${_travelers == 1 ? 'person' : 'people'}'),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    onPressed: _travelers > 1
                        ? () => setState(() => _travelers--)
                        : null,
                    icon: const Icon(Icons.remove_circle_outline),
                  ),
                  IconButton(
                    onPressed: _travelers < 9
                        ? () => setState(() => _travelers++)
                        : null,
                    icon: const Icon(Icons.add_circle_outline),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          FilledButton.icon(
            onPressed: _submitBooking,
            icon: const Icon(Icons.arrow_forward_rounded),
            label: const Text('Continue'),
            style:
                FilledButton.styleFrom(minimumSize: const Size.fromHeight(52)),
          ),
          const SizedBox(height: 12),
          const Text(
            'Demo booking form. No payment or reservation is made.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Color(0xFF85859A), fontSize: 12),
          ),
        ],
      );

  Future<void> _chooseDate() async {
    final today = DateTime.now();
    final date = await showDatePicker(
      context: context,
      initialDate: _date ?? today.add(const Duration(days: 7)),
      firstDate: today,
      lastDate: today.add(const Duration(days: 365)),
    );
    if (date != null) setState(() => _date = date);
  }

  void _submitBooking() {
    if (_selectedPlace == null || _date == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Choose a destination and travel date.')),
      );
      return;
    }
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Trip details saved'),
        content: Text(
            '$_type for ${_selectedPlace!.name} on ${_formatDate(_date!)}.'),
        actions: [
          FilledButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Done')),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) => '${date.day}/${date.month}/${date.year}';
}
