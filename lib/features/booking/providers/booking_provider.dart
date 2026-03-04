import 'package:flutter/material.dart';

import '../../../data/repositories/booking_repository.dart';
import '../../auth/services/auth_service.dart';
import '../models/booking.dart';

/// Provider for managing the user's bookings state.
class BookingProvider extends ChangeNotifier {
  List<Booking> _bookings = [];
  bool _isLoading = false;

  List<Booking> get bookings => _bookings;
  bool get isLoading => _isLoading;

  BookingProvider() {
    AuthService.authStateChanges.listen((user) {
      if (user != null) {
        loadBookings();
      } else {
        _bookings.clear();
        notifyListeners();
      }
    });
  }

  /// Load bookings from the repository (local or remote).
  Future<void> loadBookings() async {
    _isLoading = true;
    notifyListeners();

    try {
      final loaded = await BookingRepository.getBookings();
      // Sort by date descending
      loaded.sort((a, b) => b.date.compareTo(a.date));
      _bookings = loaded;
    } catch (e) {
      debugPrint('Error loading bookings: $e');
      _bookings = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Add a new booking.
  Future<void> addBooking(Booking booking) async {
    await BookingRepository.saveBooking(booking);
    _bookings.insert(0, booking);
    notifyListeners();
  }
}
