import 'package:flutter/material.dart';

import '../../services/firestore_service.dart';
import '../../services/local_storage_service.dart';
import '../../features/auth/services/auth_service.dart';
import '../../features/booking/models/booking.dart';

/// Repository — orchestrates local vs remote booking persistence.
class BookingRepository {
  BookingRepository._();

  /// Save a booking: to Firestore if logged in, locally if not.
  static Future<void> saveBooking(Booking booking) async {
    final user = AuthService.currentUser;
    if (user != null) {
      await FirestoreService.addBooking(user.uid, booking.toMap());
    } else {
      final localBookings = LocalStorageService.getLocalBookings();
      localBookings.add(booking.toMap());
      await LocalStorageService.saveLocalBookings(localBookings);
    }
  }

  /// Fetch all bookings: from Firestore if logged in, locally if not.
  static Future<List<Booking>> getBookings() async {
    final user = AuthService.currentUser;
    if (user != null) {
      try {
        final maps = await FirestoreService.getBookings(user.uid);
        return maps.map(Booking.fromMap).toList();
      } catch (e) {
        debugPrint('Error fetching remote bookings: $e');
        return _getLocalBookings();
      }
    } else {
      return _getLocalBookings();
    }
  }

  /// Get bookings from local storage.
  static List<Booking> _getLocalBookings() {
    try {
      final maps = LocalStorageService.getLocalBookings();
      return maps.map(Booking.fromMap).toList();
    } catch (e) {
      debugPrint('Error parsing local bookings: $e');
      // If local data is corrupted, clear it to avoid future crashes
      LocalStorageService.clearLocalBookings();
      return [];
    }
  }
}
