import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../models/create_booking_request.dart';
import '../../models/place.dart';

/// Modal booking form returning a validated [CreateBookingRequest].
class BookingFormDialog extends StatefulWidget {
  final Place place;

  const BookingFormDialog({
    super.key,
    required this.place,
  });

  static Future<CreateBookingRequest?> show(BuildContext context, Place place) {
    return showDialog<CreateBookingRequest>(
      context: context,
      builder: (_) => BookingFormDialog(place: place),
    );
  }

  @override
  State<BookingFormDialog> createState() => _BookingFormDialogState();
}

class _BookingFormDialogState extends State<BookingFormDialog> {
  final _guestController = TextEditingController(text: 'TASC Guest');
  late DateTime _selectedDate;
  int _guests = 2;
  String? _validationError;

  @override
  void initState() {
    super.initState();
    _selectedDate = DateTime.now().add(const Duration(days: 1));
  }

  @override
  void dispose() {
    _guestController.dispose();
    super.dispose();
  }

  String get _formattedDate {
    final y = _selectedDate.year.toString().padLeft(4, '0');
    final m = _selectedDate.month.toString().padLeft(2, '0');
    final d = _selectedDate.day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: now,
      lastDate: now.add(const Duration(days: 365)),
    );
    if (picked != null && mounted) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  void _submit() {
    final guestName = _guestController.text.trim();
    if (guestName.isEmpty) {
      setState(() {
        _validationError = 'Please enter a guest name.';
      });
      return;
    }

    Navigator.of(context).pop(
      CreateBookingRequest(
        placeId: widget.place.id,
        guestName: guestName,
        checkInDate: _formattedDate,
        guests: _guests,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final totalPrice = widget.place.price * _guests;

    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      title: Text('Book ${widget.place.name}'),
      content: SizedBox(
        width: 320,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
                controller: _guestController,
                decoration: InputDecoration(
                  labelText: 'Guest Name',
                  prefixIcon: const Icon(Icons.person_outline),
                  errorText: _validationError,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onChanged: (_) {
                  if (_validationError != null) {
                    setState(() => _validationError = null);
                  }
                },
              ),
              const SizedBox(height: 14),
              InkWell(
                onTap: _pickDate,
                borderRadius: BorderRadius.circular(12),
                child: InputDecorator(
                  decoration: InputDecoration(
                    labelText: 'Check-in Date',
                    prefixIcon: const Icon(Icons.calendar_today_outlined),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(_formattedDate),
                ),
              ),
              const SizedBox(height: 14),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Guests',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        onPressed: _guests > 1 ? () => setState(() => _guests--) : null,
                        icon: const Icon(Icons.remove_circle_outline),
                      ),
                      Text(
                        '$_guests',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      IconButton(
                        onPressed: _guests < 10 ? () => setState(() => _guests++) : null,
                        icon: const Icon(Icons.add_circle_outline),
                      ),
                    ],
                  ),
                ],
              ),
              const Divider(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '\$${widget.place.price.toStringAsFixed(0)} x $_guests',
                    style: const TextStyle(color: AppColors.textSecondary),
                  ),
                  Text(
                    'Total: \$${totalPrice.toStringAsFixed(0)}',
                    style: const TextStyle(
                      color: AppColors.primaryPurple,
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: _submit,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primaryPurple,
            foregroundColor: Colors.white,
          ),
          child: const Text('Confirm Booking'),
        ),
      ],
    );
  }
}
