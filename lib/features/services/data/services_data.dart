import '../../../core/constants/app_assets.dart';
import '../models/spa_service.dart';

/// Mock data — list of available spa services.
class ServicesData {
  ServicesData._();

  static const List<SpaService> allServices = [
    SpaService(
      id: 'massage',
      nameKey: 'massageName',
      descriptionKey: 'massageDesc',
      durationMinutes: 60,
      priceAmount: 220,
      imagePath: AppAssets.massageImage,
    ),
    SpaService(
      id: 'facial',
      nameKey: 'facialName',
      descriptionKey: 'facialDesc',
      durationMinutes: 45,
      priceAmount: 55,
      imagePath: AppAssets.facialImage,
    ),
    SpaService(
      id: 'hammam',
      nameKey: 'hammamName',
      descriptionKey: 'hammamDesc',
      durationMinutes: 30,
      priceAmount: 280,
      imagePath: AppAssets.hammamImage,
    ),
    SpaService(
      id: 'manicure',
      nameKey: 'manicureName',
      descriptionKey: 'manicureDesc',
      durationMinutes: 45,
      priceAmount: 40,
      imagePath: AppAssets.manicureImage,
    ),
  ];
}
