import '../../core/utils/formatters.dart';
import 'catalog_model.dart';

class VehicleModel {
  final int id;
  final int userId;
  final int vehicleTypeId;
  final String licensePlate;
  final String brand;
  final String model;
  final String? color;
  final int? manufactureYear;
  final bool isDefault;
  final VehicleTypeModel? vehicleType;

  VehicleModel({
    required this.id,
    required this.userId,
    required this.vehicleTypeId,
    required this.licensePlate,
    required this.brand,
    required this.model,
    this.color,
    this.manufactureYear,
    this.isDefault = false,
    this.vehicleType,
  });

  factory VehicleModel.fromJson(Map<String, dynamic> json) {
    return VehicleModel(
      id: AppFormatters.toInt(json['id']),
      userId: AppFormatters.toInt(json['user_id']),
      vehicleTypeId: AppFormatters.toInt(json['vehicle_type_id']),
      licensePlate: json['license_plate']?.toString() ?? '',
      brand: json['brand']?.toString() ?? '',
      model: json['model']?.toString() ?? '',
      color: json['color']?.toString(),
      manufactureYear: json['manufacture_year'] != null
          ? AppFormatters.toInt(json['manufacture_year'])
          : null,
      isDefault: json['is_default'] == true || json['is_default'] == 1,
      vehicleType: json['vehicleType'] is Map<String, dynamic>
          ? VehicleTypeModel.fromJson(json['vehicleType'])
          : null,
    );
  }
}
