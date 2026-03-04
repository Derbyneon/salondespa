import 'package:intl/intl.dart';

/// Utility helpers for date and time formatting.
class DateFormatter {
  DateFormatter._();

  /// Format date as "Lun 12 Mar 2026" or "Mon Mar 12, 2026".
  static String formatDate(DateTime date, {String locale = 'fr'}) {
    return DateFormat.yMMMEd(locale).format(date);
  }

  /// Format time as "14:00".
  static String formatTime(int hour) {
    return '${hour.toString().padLeft(2, '0')}:00';
  }

  /// Check if a date is today.
  static bool isToday(DateTime date) {
    final now = DateTime.now();
    return date.year == now.year &&
        date.month == now.month &&
        date.day == now.day;
  }
}
