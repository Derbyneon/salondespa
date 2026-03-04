import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../auth/services/auth_service.dart';
import '../../../services/firestore_service.dart';
import '../../../services/local_storage_service.dart';

/// Provider for app settings: theme mode and locale.
class SettingsProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.light;
  Locale _locale = const Locale('fr');

  ThemeMode get themeMode => _themeMode;
  Locale get locale => _locale;

  /// Load persisted settings from local storage.
  void loadSettings() {
    // Theme
    final savedTheme = LocalStorageService.getThemeMode();
    switch (savedTheme) {
      case 'dark':
        _themeMode = ThemeMode.dark;
      case 'light':
        _themeMode = ThemeMode.light;
      default:
        _themeMode = ThemeMode.light;
    }

    // Locale
    final savedLocale = LocalStorageService.getLocale();
    _locale = Locale(savedLocale);

    // Listen to Auth state changes to sync settings automatically
    AuthService.authStateChanges.listen((User? user) {
      if (user != null) {
        syncWithUser(user.uid);
      }
    });
  }

  /// Toggle between light and dark theme.
  Future<void> toggleTheme() async {
    _themeMode =
        _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    final themeStr = _themeMode == ThemeMode.dark ? 'dark' : 'light';
    await LocalStorageService.setThemeMode(themeStr);
    
    // Sync to Firestore if logged in
    final user = AuthService.currentUser;
    if (user != null) {
      await FirestoreService.updateUserSettings(user.uid, {
        'theme': themeStr,
        'locale': _locale.languageCode,
      });
    }
    
    notifyListeners();
  }

  /// Set a specific locale.
  Future<void> setLocale(Locale newLocale) async {
    _locale = newLocale;
    await LocalStorageService.setLocale(newLocale.languageCode);
    
    // Sync to Firestore if logged in
    final user = AuthService.currentUser;
    if (user != null) {
      final themeStr = _themeMode == ThemeMode.dark ? 'dark' : 'light';
      await FirestoreService.updateUserSettings(user.uid, {
        'theme': themeStr,
        'locale': _locale.languageCode,
      });
    }
    
    notifyListeners();
  }

  /// Sync settings from Firestore data.
  Future<void> syncFromFirestore(Map<String, dynamic> settings) async {
    if (settings.containsKey('theme')) {
      final themeStr = settings['theme'] as String;
      _themeMode = themeStr == 'dark' ? ThemeMode.dark : ThemeMode.light;
      await LocalStorageService.setThemeMode(themeStr);
    }
    if (settings.containsKey('locale')) {
      final localeStr = settings['locale'] as String;
      _locale = Locale(localeStr);
      await LocalStorageService.setLocale(localeStr);
    }
    notifyListeners();
  }

  /// Sync settings with a specific user.
  Future<void> syncWithUser(String uid) async {
    final settings = await FirestoreService.getUserSettings(uid);
    if (settings != null) {
      await syncFromFirestore(settings);
    } else {
      // Push current local settings to DB
      final themeStr = _themeMode == ThemeMode.dark ? 'dark' : 'light';
      await FirestoreService.updateUserSettings(uid, {
        'theme': themeStr,
        'locale': _locale.languageCode,
      });
    }
  }
}
