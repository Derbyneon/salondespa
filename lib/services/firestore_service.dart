import 'package:cloud_firestore/cloud_firestore.dart';

/// Abstraction over Cloud Firestore for remote CRUD operations.
class FirestoreService {
  FirestoreService._();

  static final FirebaseFirestore _db = FirebaseFirestore.instance;

  // ─── Bookings ─────────────────────────────────────────────

  /// Get the top-level bookings collection reference.
  static CollectionReference<Map<String, dynamic>> get _bookingsRef {
    return _db.collection('bookings');
  }

  /// Fetch all bookings for a user.
  static Future<List<Map<String, dynamic>>> getBookings(String uid) async {
    final snapshot = await _bookingsRef
        .where('userId', isEqualTo: uid)
        .orderBy('createdAt', descending: true)
        .get();
    return snapshot.docs.map((doc) {
      final data = doc.data();
      data['id'] = doc.id;
      return data;
    }).toList();
  }

  /// Add a new booking for a user.
  static Future<void> addBooking(
    String uid,
    Map<String, dynamic> booking,
  ) async {
    await _bookingsRef.add({
      ...booking,
      'userId': uid,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  /// Migrate a list of local bookings to Firestore for a given user.
  static Future<void> migrateLocalBookings(
    String uid,
    List<Map<String, dynamic>> localBookings,
  ) async {
    final batch = _db.batch();
    for (final booking in localBookings) {
      final docRef = _bookingsRef.doc();
      batch.set(docRef, {
        ...booking,
        'userId': uid,
        'createdAt': FieldValue.serverTimestamp(),
        'migratedFromLocal': true,
      });
    }
    await batch.commit();
  }

  // ─── User profile ────────────────────────────────────────

  /// Create or update user profile document.
  static Future<void> setUserProfile(
    String uid,
    Map<String, dynamic> data,
  ) async {
    await _db.collection('users').doc(uid).set(
          data,
          SetOptions(merge: true),
        );
  }

  /// Get user settings from profile.
  static Future<Map<String, dynamic>?> getUserSettings(String uid) async {
    final doc = await _db.collection('users').doc(uid).get();
    if (doc.exists && doc.data()!.containsKey('settings')) {
      return doc.data()!['settings'] as Map<String, dynamic>;
    }
    return null;
  }

  /// Update user settings.
  static Future<void> updateUserSettings(
    String uid,
    Map<String, dynamic> settings,
  ) async {
    await _db.collection('users').doc(uid).set(
      {'settings': settings},
      SetOptions(merge: true),
    );
  }
}
