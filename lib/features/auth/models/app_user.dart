import 'package:firebase_auth/firebase_auth.dart';

/// Simple user model wrapping FirebaseAuth User.
class AppUser {
  const AppUser({
    required this.uid,
    required this.email,
    this.fullName,
  });

  final String uid;
  final String email;
  final String? fullName;

  /// Create from Firebase User.
  factory AppUser.fromFirebaseUser(User user) {
    return AppUser(
      uid: user.uid,
      email: user.email ?? '',
      fullName: user.displayName,
    );
  }
}
