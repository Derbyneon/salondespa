/// Data model for a spa service.
class SpaService {
  const SpaService({
    required this.id,
    required this.nameKey,
    required this.descriptionKey,
    required this.durationMinutes,
    required this.priceAmount,
    required this.imagePath,
  });

  final String id;

  /// Localization key for the service name (e.g., 'massageName').
  final String nameKey;

  /// Localization key for the service description.
  final String descriptionKey;

  final int durationMinutes;
  final int priceAmount;
  final String imagePath;

  /// Convert to a map for local/remote storage.
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nameKey': nameKey,
      'durationMinutes': durationMinutes,
      'priceAmount': priceAmount,
    };
  }
}
