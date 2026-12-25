import 'package:material_ui/material_ui.dart';

import '../core/utils/currency_formatter.dart';
import '../models/place.dart';
import '../services/booking_service.dart';
import 'flight_payment_page.dart';

/// Step 1 of the booking flow: review flight details, pick a seat, add extra
/// baggage, and enter passenger information.
class FlightBookingPage extends StatefulWidget {
  const FlightBookingPage({
    super.key,
    required this.place,
    required this.bookingService,
  });

  final Place place;
  final BookingService bookingService;

  @override
  State<FlightBookingPage> createState() => _FlightBookingPageState();
}

class _FlightBookingPageState extends State<FlightBookingPage> {
  static const int _extraBaggageFeeVnd = 250000;
  static const Set<String> _takenSeats = {'1B', '2C', '3A'};
  static const List<String> _rows = ['1', '2', '3', '4'];
  static const List<String> _cols = ['A', 'B', 'C', 'D'];

  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();

  String _selectedSeat = '1A';
  bool _extraBaggage = false;

  int get _totalPriceVnd =>
      (widget.place.priceVnd ?? 0) + (_extraBaggage ? _extraBaggageFeeVnd : 0);

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _goToPayment() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final result = await Navigator.of(context).push<String>(
      MaterialPageRoute(
        builder: (_) => FlightPaymentPage(
          place: widget.place,
          bookingService: widget.bookingService,
          seatNumber: _selectedSeat,
          extraBaggage: _extraBaggage,
          passengerName: _nameController.text.trim(),
          passengerEmail: _emailController.text.trim(),
          passengerPhone: _phoneController.text.trim(),
          totalPriceVnd: _totalPriceVnd,
        ),
      ),
    );

    if (mounted && result != null) {
      Navigator.of(context).pop(result);
    }
  }

  @override
  Widget build(BuildContext context) {
    final place = widget.place;
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),
      appBar: AppBar(
        backgroundColor: const Color(0xFF6357CC),
        foregroundColor: Colors.white,
        title: const Text(
          'Đặt vé máy bay',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildFlightSummary(place),
                    const SizedBox(height: 20),
                    _buildSeatSelector(),
                    const SizedBox(height: 18),
                    _buildBaggageOption(),
                    const SizedBox(height: 20),
                    const Text(
                      'Thông tin hành khách',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF232323),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _nameController,
                      textCapitalization: TextCapitalization.words,
                      decoration: _inputDecoration('Họ và tên', Icons.person_outline_rounded),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Vui lòng nhập họ và tên';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      decoration: _inputDecoration('Email nhận vé', Icons.email_outlined),
                      validator: (value) {
                        if (value == null || !value.trim().contains('@')) {
                          return 'Vui lòng nhập email hợp lệ';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _phoneController,
                      keyboardType: TextInputType.phone,
                      decoration: _inputDecoration('Số điện thoại', Icons.phone_outlined),
                      validator: (value) {
                        if (value == null || value.trim().length < 9) {
                          return 'Vui lòng nhập số điện thoại hợp lệ';
                        }
                        return null;
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
          _buildBottomBar(),
        ],
      ),
    );
  }

  InputDecoration _inputDecoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon, color: const Color(0xFF6357CC)),
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
      ),
    );
  }

  Widget _buildFlightSummary(Place place) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  '${place.airline ?? ''} • ${place.flightCode ?? ''}',
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF232323),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                place.seatClass ?? 'Economy',
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF6357CC),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            '${place.departureAirport} (${place.departureTime})  →  ${place.arrivalAirport} (${place.arrivalTime}) • ${place.flightDuration}',
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Color(0xFF424242),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Hành lý: ${place.baggageAllowance ?? '-'}',
            style: const TextStyle(fontSize: 12, color: Color(0xFF757575)),
          ),
          const SizedBox(height: 4),
          Text(
            'Tiện ích: ${(place.hasWifi ?? false) ? 'Có Wifi' : 'Không Wifi'} • ${(place.hasMeal ?? false) ? 'Có đồ ăn' : 'Không đồ ăn'}',
            style: const TextStyle(fontSize: 12, color: Color(0xFF757575)),
          ),
        ],
      ),
    );
  }

  Widget _buildSeatSelector() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Chọn ghế ngồi',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF232323),
                ),
              ),
              Text(
                'Đang chọn: $_selectedSeat',
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF6357CC),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _SeatLegend(color: Color(0xFFE0E0E0), label: 'Đã đặt'),
              SizedBox(width: 14),
              _SeatLegend(color: Color(0xFFECE9FF), label: 'Còn trống'),
              SizedBox(width: 14),
              _SeatLegend(color: Color(0xFF6357CC), label: 'Đang chọn'),
            ],
          ),
          const SizedBox(height: 12),
          ..._rows.map((row) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildSeatTile('$row${_cols[0]}'),
                  const SizedBox(width: 8),
                  _buildSeatTile('$row${_cols[1]}'),
                  const SizedBox(width: 28),
                  _buildSeatTile('$row${_cols[2]}'),
                  const SizedBox(width: 8),
                  _buildSeatTile('$row${_cols[3]}'),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildSeatTile(String seatCode) {
    final isTaken = _takenSeats.contains(seatCode);
    final isSelected = _selectedSeat == seatCode;

    final bgColor = isTaken
        ? const Color(0xFFE0E0E0)
        : isSelected
            ? const Color(0xFF6357CC)
            : const Color(0xFFECE9FF);
    final textColor = isTaken
        ? const Color(0xFF9E9E9E)
        : isSelected
            ? Colors.white
            : const Color(0xFF423A96);

    return GestureDetector(
      onTap: isTaken
          ? null
          : () {
              setState(() {
                _selectedSeat = seatCode;
              });
            },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 140),
        width: 48,
        height: 40,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(
          seatCode,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: textColor,
          ),
        ),
      ),
    );
  }

  Widget _buildBaggageOption() {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      clipBehavior: Clip.antiAlias,
      child: SwitchListTile(
        value: _extraBaggage,
        activeTrackColor: const Color(0xFF6357CC),
        onChanged: (value) {
          setState(() {
            _extraBaggage = value;
          });
        },
        title: const Text(
          'Thêm +15kg hành lý ký gửi',
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        ),
        subtitle: const Text(
          '+250.000 đ',
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: Color(0xFF6357CC),
          ),
        ),
        secondary: const Icon(
          Icons.luggage_rounded,
          color: Color(0xFF3EC8BC),
        ),
      ),
    );
  }

  Widget _buildBottomBar() {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 12,
            offset: const Offset(0, -3),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Tổng tạm tính',
                    style: TextStyle(fontSize: 11, color: Color(0xFF757575)),
                  ),
                  Text(
                    CurrencyFormatter.formatVnd(_totalPriceVnd),
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF6357CC),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 48,
              child: ElevatedButton(
                onPressed: _goToPayment,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6357CC),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const Text(
                  'Tiếp tục thanh toán',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SeatLegend extends StatelessWidget {
  const _SeatLegend({required this.color, required this.label});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 14,
          height: 14,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        const SizedBox(width: 5),
        Text(
          label,
          style: const TextStyle(fontSize: 11, color: Color(0xFF616161)),
        ),
      ],
    );
  }
}
