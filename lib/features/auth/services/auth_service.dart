import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

import '../../../services/firestore_service.dart';
import '../../../services/local_storage_service.dart';

/// Abstraction over Firebase Auth operations.
class AuthService {
  AuthService._();

  static final FirebaseAuth _auth = FirebaseAuth.instance;

  /// Current Firebase user (null if not logged in).
  static User? get currentUser => _auth.currentUser;

  /// Stream of auth state changes.
  static Stream<User?> get authStateChanges => _auth.authStateChanges();

  /// Register with email and password.
  static Future<User?> register({
    required String email,
    required String password,
    required String fullName,
  }) async {
    final credential = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    final user = credential.user;
    if (user != null) {
      // Update display name
      await user.updateDisplayName(fullName);

      // Create user profile in Firestore
      await FirestoreService.setUserProfile(user.uid, {
        'email': email,
        'fullName': fullName,
        'createdAt': DateTime.now().toIso8601String(),
      });

      // Migrate local bookings to Firestore
      await _migrateLocalData(user.uid);
    }
    return user;
  }

  /// Sign in with email and password.
  static Future<User?> login({
    required String email,
    required String password,
  }) async {
    final credential = await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    
    // Migrate any local bookings made while logged out to the existing account
    if (credential.user != null) {
      await _migrateLocalData(credential.user!.uid);
    }
    
    return credential.user;
  }

  /// Sign out.
  static Future<void> logout() async {
    await _auth.signOut();
  }

  /// Send password reset email.
  static Future<void> resetPassword(String email) async {
    await _auth.sendPasswordResetEmail(email: email);
  }

  /// Migrate local bookings to Firestore for a user.
  static Future<void> _migrateLocalData(String uid) async {
    try {
      final localBookings = LocalStorageService.getLocalBookings();
      if (localBookings.isNotEmpty) {
        await FirestoreService.migrateLocalBookings(uid, localBookings);
        await LocalStorageService.clearLocalBookings();
      }
    } catch (e) {
      debugPrint('Migration error: $e');
    }
  }
}
