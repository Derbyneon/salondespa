import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

import '../models/app_user.dart';
import '../services/auth_service.dart';

/// Auth state provider — manages user session and auth operations.
class AuthProvider extends ChangeNotifier {
  AppUser? _user;
  bool _isLoading = false;
  String? _error;

  AppUser? get user => _user;
  bool get isLoading => _isLoading;
  bool get isLoggedIn => _user != null;
  String? get error => _error;

  /// Check current auth state on app start.
  Future<void> checkAuthState() async {
    final firebaseUser = AuthService.currentUser;
    if (firebaseUser != null) {
      _user = AppUser.fromFirebaseUser(firebaseUser);
      notifyListeners();
    }
  }

  /// Register a new user.
  Future<bool> register({
    required String email,
    required String password,
    required String fullName,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final firebaseUser = await AuthService.register(
        email: email,
        password: password,
        fullName: fullName,
      );
      if (firebaseUser != null) {
        _user = AppUser.fromFirebaseUser(firebaseUser);
      }
      _isLoading = false;
      notifyListeners();
      return true;
    } on FirebaseAuthException catch (e) {
      _error = _mapAuthError(e.code);
      _isLoading = false;
      notifyListeners();
      return false;
    } catch (e) {
      debugPrint('Registration error: $e');
      _error = 'registrationFailed';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Log in an existing user.
  Future<bool> login({
    required String email,
    required String password,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final firebaseUser = await AuthService.login(
        email: email,
        password: password,
      );
      if (firebaseUser != null) {
        _user = AppUser.fromFirebaseUser(firebaseUser);
      }
      _isLoading = false;
      notifyListeners();
      return true;
    } on FirebaseAuthException catch (e) {
      _error = _mapAuthError(e.code);
      _isLoading = false;
      notifyListeners();
      return false;
    } catch (e) {
      debugPrint('Login error: $e');
      _error = 'loginFailed';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Log out.
  Future<void> logout() async {
    await AuthService.logout();
    _user = null;
    notifyListeners();
  }

  /// Send password reset email.
  Future<bool> resetPassword(String email) async {
    try {
      await AuthService.resetPassword(email);
      return true;
    } catch (_) {
      return false;
    }
  }

  /// Clear error state.
  void clearError() {
    _error = null;
    notifyListeners();
  }

  /// Map Firebase auth error codes to user-facing keys.
  String _mapAuthError(String code) {
    switch (code) {
      case 'weak-password':
        return 'weakPassword';
      case 'email-already-in-use':
        return 'emailInUse';
      case 'invalid-email':
        return 'invalidEmail';
      case 'user-not-found':
      case 'wrong-password':
      case 'invalid-credential':
        return 'loginFailed';
      default:
        return 'unknownError';
    }
  }
}
