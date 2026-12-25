import 'package:material_ui/material_ui.dart';

import '../core/utils/currency_formatter.dart';
import '../models/place.dart';
import '../services/booking_service.dart';
import 'booking_success_page.dart';

/// Virtual payment step supporting Card, MoMo, and QR bank transfer simulation.
class FlightPaymentPage extends StatefulWidget {
  const FlightPaymentPage({
    super.key,
    required this.place,
    required this.bookingService,
    required this.seatNumber,
    required this.extraBaggage,
    required this.passengerName,
    required this.passengerEmail,
    required this.passengerPhone,
    required this.totalPriceVnd,
  });

  final Place place;
  final BookingService bookingService;
  final String seatNumber;
  final bool extraBaggage;
  final String passengerName;
  final String passengerEmail;
  final String passengerPhone;
  final int totalPriceVnd;

  @override
  State<FlightPaymentPage> createState() => _FlightPaymentPageState();
}

class _FlightPaymentPageState extends State<FlightPaymentPage> {
  static const _methods = <String>[
    'Thẻ tín dụng / Ghi nợ',
    'Ví MoMo (Thanh toán ảo)',
    'Chuyển khoản QR ảo',
  ];

  String _selectedMethod = _methods[0];
  bool _isProcessing = false;

  final _cardNumberController =
      TextEditingController(text: '4532 8910 2234 8899');
  final _cardHolderController = TextEditingController(text: 'NGUYEN VAN A');
  final _expiryController = TextEditingController(text: '12/28');
  final _cvvController = TextEditingController(text: '888');

  @override
  void dispose() {
    _cardNumberController.dispose();
    _cardHolderController.dispose();
    _expiryController.dispose();
    _cvvController.dispose();
    super.dispose();
  }

  Future<void> _handlePay() async {
    setState(() {
      _isProcessing = true;
    });

    try {
      await Future<void>.delayed(const Duration(milliseconds: 500));
      final booking = await widget.bookingService.createBooking(
        placeId: widget.place.id,
        passengerName: widget.passengerName,
        passengerEmail: widget.passengerEmail,
        passengerPhone: widget.passengerPhone,
        seatNumber: widget.seatNumber,
        extraBaggage: widget.extraBaggage,
        paymentMethod: _selectedMethod,
      );

      if (!mounted) {
        return;
      }

      final result = await Navigator.of(context).pushReplacement<String, dynamic>(
        MaterialPageRoute(
          builder: (_) => BookingSuccessPage(booking: booking),
        ),
      );
      if (mounted && result != null) {
        Navigator.of(context).pop(result);
      }
    } catch (error) {
      if (!mounted) {
        return;
      }
      setState(() {
        _isProcessing = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Thanh toán thất bại: $error'),
          backgroundColor: const Color(0xFFD32F2F),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),
      appBar: AppBar(
        backgroundColor: const Color(0xFF6357CC),
        foregroundColor: Colors.white,
        title: const Text(
          'Thanh toán ảo',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildOrderSummary(),
                  const SizedBox(height: 20),
                  const Text(
                    'Chọn phương thức thanh toán',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF232323),
                    ),
                  ),
                  const SizedBox(height: 12),
                  _PaymentOptionCard(
                    icon: Icons.credit_card_rounded,
                    iconColor: const Color(0xFF6357CC),
                    title: _methods[0],
                    subtitle: 'Visa / Mastercard (mô phỏng)',
                    selected: _selectedMethod == _methods[0],
                    onTap: () => setState(() => _selectedMethod = _methods[0]),
                  ),
                  const SizedBox(height: 10),
                  _PaymentOptionCard(
                    icon: Icons.account_balance_wallet_rounded,
                    iconColor: const Color(0xFFD82D8B),
                    title: _methods[1],
                    subtitle: 'Thanh toán nhanh không cần thẻ thật',
                    selected: _selectedMethod == _methods[1],
                    onTap: () => setState(() => _selectedMethod = _methods[1]),
                  ),
                  const SizedBox(height: 10),
                  _PaymentOptionCard(
                    icon: Icons.qr_code_2_rounded,
                    iconColor: const Color(0xFF0E8A7D),
                    title: _methods[2],
                    subtitle: 'TPBank • TASC TRAVEL (tự động duyệt)',
                    selected: _selectedMethod == _methods[2],
                    onTap: () => setState(() => _selectedMethod = _methods[2]),
                  ),
                  const SizedBox(height: 18),
                  _buildSelectedMethodPanel(),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFF8E1),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFFFFE082)),
                    ),
                    child: const Row(
                      children: [
                        Icon(
                          Icons.info_outline_rounded,
                          color: Color(0xFFF59E0B),
                          size: 20,
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'Chế độ demo: Giao dịch không trừ tiền thật và sẽ tạo mã vé ngay lập tức.',
                            style: TextStyle(
                              fontSize: 12,
                              color: Color(0xFF6D4C00),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          _buildBottomPayBar(),
        ],
      ),
    );
  }

  Widget _buildOrderSummary() {
    final baggageText = widget.extraBaggage
        ? '${widget.place.baggageAllowance ?? ''} (+15kg thêm)'
        : widget.place.baggageAllowance ?? '';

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
                  '${widget.place.airline} • ${widget.place.flightCode}',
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
                '${widget.place.departureAirport} → ${widget.place.arrivalAirport}',
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF6357CC),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          _SummaryLine(label: 'Hành khách', value: widget.passengerName),
          _SummaryLine(
            label: 'Ghế đã chọn',
            value: '${widget.seatNumber} (${widget.place.seatClass ?? 'Economy'})',
          ),
          _SummaryLine(label: 'Hành lý', value: baggageText),
          _SummaryLine(
            label: 'Thời gian',
            value:
                '${widget.place.departureTime} - ${widget.place.arrivalTime} (${widget.place.flightDuration})',
          ),
          const Divider(height: 18, color: Color(0xFFEEEEEE)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Tổng thanh toán',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
              ),
              Text(
                CurrencyFormatter.formatVnd(widget.totalPriceVnd),
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF6357CC),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSelectedMethodPanel() {
    if (_selectedMethod == _methods[0]) {
      return Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF5146B6), Color(0xFF7B61FF)],
                ),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'TASC DEMO CARD',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 1,
                        ),
                      ),
                      Icon(Icons.credit_card_rounded, color: Colors.white),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Text(
                    _cardNumberController.text,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.5,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        _cardHolderController.text,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        'EXP ${_expiryController.text}',
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: _cardNumberController,
              onChanged: (_) => setState(() {}),
              decoration: const InputDecoration(
                labelText: 'Số thẻ ảo',
                border: OutlineInputBorder(),
                isDense: true,
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _cardHolderController,
              onChanged: (_) => setState(() {}),
              decoration: const InputDecoration(
                labelText: 'Tên chủ thẻ',
                border: OutlineInputBorder(),
                isDense: true,
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _expiryController,
                    onChanged: (_) => setState(() {}),
                    decoration: const InputDecoration(
                      labelText: 'Hết hạn',
                      border: OutlineInputBorder(),
                      isDense: true,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    controller: _cvvController,
                    decoration: const InputDecoration(
                      labelText: 'CVV',
                      border: OutlineInputBorder(),
                      isDense: true,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    }

    if (_selectedMethod == _methods[1]) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFFFDEEF6),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFF5B6D9)),
        ),
        child: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Ví MoMo mô phỏng',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 15,
                color: Color(0xFFD82D8B),
              ),
            ),
            SizedBox(height: 6),
            Text(
              'SĐT ví demo: 0988 888 888 • OTP tự động xác nhận: 123456',
              style: TextStyle(fontSize: 13, color: Color(0xFF5A2742)),
            ),
          ],
        ),
      );
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Container(
            width: 132,
            height: 132,
            decoration: BoxDecoration(
              color: const Color(0xFFF2F5F7),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFD0DCE0)),
            ),
            child: const Icon(
              Icons.qr_code_2_rounded,
              size: 100,
              color: Color(0xFF232323),
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'TPBank • STK: 0123 4567 8999\nChủ TK: TASC TRAVEL DEMO',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Color(0xFF232323),
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Bấm "Thanh toán ngay" để giả lập hệ thống đã nhận tiền.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12, color: Color(0xFF757575)),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomPayBar() {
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
                    'Số tiền thanh toán',
                    style: TextStyle(fontSize: 11, color: Color(0xFF757575)),
                  ),
                  Text(
                    CurrencyFormatter.formatVnd(widget.totalPriceVnd),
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
                onPressed: _isProcessing ? null : _handlePay,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6357CC),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: _isProcessing
                    ? const SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.5,
                          color: Colors.white,
                        ),
                      )
                    : const Text(
                        'Thanh toán ngay',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PaymentOptionCard extends StatelessWidget {
  const _PaymentOptionCard({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: selected ? const Color(0xFF6357CC) : const Color(0xFFE0E0E0),
            width: selected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: iconColor.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: iconColor, size: 22),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF232323),
                    ),
                  ),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFF757575),
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              selected
                  ? Icons.radio_button_checked_rounded
                  : Icons.radio_button_unchecked_rounded,
              color: selected
                  ? const Color(0xFF6357CC)
                  : const Color(0xFFBDBDBD),
            ),
          ],
        ),
      ),
    );
  }
}

class _SummaryLine extends StatelessWidget {
  const _SummaryLine({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 96,
            child: Text(
              label,
              style: const TextStyle(fontSize: 13, color: Color(0xFF757575)),
            ),
          ),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: Color(0xFF232323),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
