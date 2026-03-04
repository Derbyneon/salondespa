import 'package:cloud_firestore/cloud_firestore.dart';

/// Data model for a booking.
class Booking {
  Booking({
    this.id,
    required this.serviceId,
    required this.serviceNameKey,
    required this.date,
    required this.hour,
    required this.priceAmount,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  final String? id;
  final String serviceId;
  final String serviceNameKey;
  final DateTime date;
  final int hour;
  final int priceAmount;
  final DateTime createdAt;

  /// Display-friendly time string.
  String get timeSlot => '${hour.toString().padLeft(2, '0')}:00';

  /// Convert to a map for local/remote storage.
  Map<String, dynamic> toMap() {
    return {
      'serviceId': serviceId,
      'serviceNameKey': serviceNameKey,
      'date': date.toIso8601String(),
      'hour': hour,
      'priceAmount': priceAmount,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  /// Create a Booking from a map (local/remote).
  factory Booking.fromMap(Map<String, dynamic> map) {
    return Booking(
      id: map['id'] as String?,
      serviceId: map['serviceId'] as String,
      serviceNameKey: map['serviceNameKey'] as String,
      date: DateTime.parse(map['date'] as String),
      hour: map['hour'] as int,
      priceAmount: map['priceAmount'] as int,
      createdAt: _parseDate(map['createdAt']),
    );
  }

  /// Helper to parse Dates that might be Strings (local) or Timestamps (Firestore).
  static DateTime _parseDate(dynamic value) {
    if (value == null) return DateTime.now();
    if (value is Timestamp) return value.toDate();
    if (value is String) return DateTime.parse(value);
    return DateTime.now();
  }
}
