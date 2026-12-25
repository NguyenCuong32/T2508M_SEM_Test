import 'package:flutter/foundation.dart';
import '../models/booking.dart';
import '../models/create_booking_request.dart';
import '../repositories/i_booking_repository.dart';

/// State manager coordinating trip bookings (SRP & DIP).
class BookingController extends ChangeNotifier {
  final IBookingRepository _repository;

  BookingController(this._repository);

  List<Booking> _bookings = const [];
  bool _isLoading = false;
  bool _isSubmitting = false;
  String? _errorMessage;
  bool _isDisposed = false;

  List<Booking> get bookings => List<Booking>.unmodifiable(_bookings);
  bool get isLoading => _isLoading;
  bool get isSubmitting => _isSubmitting;
  String? get errorMessage => _errorMessage;

  Future<void> fetchBookings() async {
    _isLoading = true;
    _errorMessage = null;
    _safeNotifyListeners();

    try {
      _bookings = await _repository.getBookings();
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      _safeNotifyListeners();
    }
  }

  Future<Booking?> createBooking(CreateBookingRequest request) async {
    _isSubmitting = true;
    _errorMessage = null;
    _safeNotifyListeners();

    try {
      final created = await _repository.createBooking(request);
      _bookings = [..._bookings, created];
      return created;
    } catch (e) {
      _errorMessage = e.toString();
      return null;
    } finally {
      _isSubmitting = false;
      _safeNotifyListeners();
    }
  }

  Future<bool> cancelBooking(String bookingId) async {
    _errorMessage = null;
    try {
      await _repository.cancelBooking(bookingId);
      _bookings = _bookings.where((booking) => booking.id != bookingId).toList();
      _safeNotifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      _safeNotifyListeners();
      return false;
    }
  }

  void _safeNotifyListeners() {
    if (!_isDisposed) {
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _isDisposed = true;
    super.dispose();
  }
}
