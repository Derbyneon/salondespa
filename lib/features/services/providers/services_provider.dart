import 'package:flutter/material.dart';

import '../data/services_data.dart';
import '../models/spa_service.dart';

/// Provider for managing the list of spa services.
class ServicesProvider extends ChangeNotifier {
  List<SpaService> _services = [];
  bool _isLoading = true;

  List<SpaService> get services => _services;
  bool get isLoading => _isLoading;

  /// Load services (simulates async fetch for shimmer effect).
  Future<void> loadServices() async {
    _isLoading = true;
    notifyListeners();

    // Simulate network delay for premium loading animation
    await Future<void>.delayed(const Duration(milliseconds: 600));

    _services = ServicesData.allServices;
    _isLoading = false;
    notifyListeners();
  }

  /// Get a service by its ID.
  SpaService? getServiceById(String id) {
    try {
      return _services.firstWhere((s) => s.id == id);
    } catch (_) {
      return null;
    }
  }
}
