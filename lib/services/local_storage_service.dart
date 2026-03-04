import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

/// Abstraction over SharedPreferences for local data persistence.
class LocalStorageService {
  LocalStorageService._();

  static late SharedPreferences _prefs;

  /// Initialize SharedPreferences instance — call once at app start.
  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // ─── Theme ────────────────────────────────────────────────
  static const String _themeKey = 'theme_mode';

  static String getThemeMode() => _prefs.getString(_themeKey) ?? 'system';

  static Future<void> setThemeMode(String mode) async {
    await _prefs.setString(_themeKey, mode);
  }

  // ─── Locale ───────────────────────────────────────────────
  static const String _localeKey = 'locale';

  static String getLocale() => _prefs.getString(_localeKey) ?? 'fr';

  static Future<void> setLocale(String locale) async {
    await _prefs.setString(_localeKey, locale);
  }

  // ─── Bookings (local) ─────────────────────────────────────
  static const String _bookingsKey = 'local_bookings';

  static List<Map<String, dynamic>> getLocalBookings() {
    try {
      final String? raw = _prefs.getString(_bookingsKey);
      if (raw == null) return [];
      final List<dynamic> decoded = jsonDecode(raw) as List<dynamic>;
      return decoded.cast<Map<String, dynamic>>();
    } catch (_) {
      // If corrupted, reset data safely
      _prefs.remove(_bookingsKey);
      return [];
    }
  }

  static Future<void> saveLocalBookings(
    List<Map<String, dynamic>> bookings,
  ) async {
    await _prefs.setString(_bookingsKey, jsonEncode(bookings));
  }

  static Future<void> clearLocalBookings() async {
    await _prefs.remove(_bookingsKey);
  }

  // ─── First launch flag ────────────────────────────────────
  static const String _firstLaunchKey = 'first_launch';

  static bool isFirstLaunch() => _prefs.getBool(_firstLaunchKey) ?? true;

  static Future<void> setFirstLaunchDone() async {
    await _prefs.setBool(_firstLaunchKey, false);
  }
}
