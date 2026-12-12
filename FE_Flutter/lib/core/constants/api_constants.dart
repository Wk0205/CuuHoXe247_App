import 'package:flutter/foundation.dart';

class ApiConstants {
  static const String _envBaseUrl = String.fromEnvironment('API_BASE_URL');

  static String get baseUrl {
    if (_envBaseUrl.isNotEmpty) return _envBaseUrl;
    if (kIsWeb) return 'http://localhost:5000/api/v1';
    if (defaultTargetPlatform == TargetPlatform.android) {
      return 'http://10.0.2.2:5000/api/v1';
    }
    return 'http://localhost:5000/api/v1';
  }

  // Auth
  static const String register = '/auth/register';
  static const String login = '/auth/login';
  static const String me = '/auth/me';
  static const String changePassword = '/auth/change-password';

  // Users
  static const String updateProfile = '/users/me';

  // Vehicles
  static const String vehicles = '/vehicles';

  // Catalog
  static const String vehicleTypes = '/catalog/vehicle-types';
  static const String incidentCategories = '/catalog/incident-categories';
  static const String pricings = '/catalog/pricings';
  static const String estimatePrice = '/catalog/estimate-price';
}
