import '../../core/utils/formatters.dart';

class VehicleTypeModel {
  final int id;
  final String code;
  final String name;
  final String? description;
  final String? iconUrl;
  final bool isActive;

  VehicleTypeModel({
    required this.id,
    required this.code,
    required this.name,
    this.description,
    this.iconUrl,
    this.isActive = true,
  });

  factory VehicleTypeModel.fromJson(Map<String, dynamic> json) {
    return VehicleTypeModel(
      id: AppFormatters.toInt(json['id']),
      code: json['code']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      description: json['description']?.toString(),
      iconUrl: json['icon_url']?.toString(),
      isActive: json['is_active'] == true || json['is_active'] == 1,
    );
  }
}

class IncidentCategoryModel {
  final int id;
  final String code;
  final String name;
  final String? description;
  final String? iconUrl;
  final bool isActive;

  IncidentCategoryModel({
    required this.id,
    required this.code,
    required this.name,
    this.description,
    this.iconUrl,
    this.isActive = true,
  });

  factory IncidentCategoryModel.fromJson(Map<String, dynamic> json) {
    return IncidentCategoryModel(
      id: AppFormatters.toInt(json['id']),
      code: json['code']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      description: json['description']?.toString(),
      iconUrl: json['icon_url']?.toString(),
      isActive: json['is_active'] == true || json['is_active'] == 1,
    );
  }
}

class PriceEstimateModel {
  final double distanceKm;
  final double basePrice;
  final double pricePerKm;
  final double distancePrice;
  final double nightSurcharge;
  final double estimatedTotal;
  final int estimatedDurationMin;

  PriceEstimateModel({
    required this.distanceKm,
    required this.basePrice,
    required this.pricePerKm,
    required this.distancePrice,
    required this.nightSurcharge,
    required this.estimatedTotal,
    required this.estimatedDurationMin,
  });

  factory PriceEstimateModel.fromJson(Map<String, dynamic> json) {
    return PriceEstimateModel(
      distanceKm: AppFormatters.toDouble(json['distance_km']),
      basePrice: AppFormatters.toDouble(json['base_price']),
      pricePerKm: AppFormatters.toDouble(json['price_per_km']),
      distancePrice: AppFormatters.toDouble(json['distance_price']),
      nightSurcharge: AppFormatters.toDouble(json['night_surcharge']),
      estimatedTotal: AppFormatters.toDouble(json['estimated_total']),
      estimatedDurationMin: AppFormatters.toInt(json['estimated_duration_min'], fallback: 30),
    );
  }
}
