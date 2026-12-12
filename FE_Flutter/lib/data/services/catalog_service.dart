import '../../core/constants/api_constants.dart';
import '../../core/network/dio_client.dart';
import '../models/catalog_model.dart';

class CatalogService {
  final DioClient _client = DioClient();

  Future<List<VehicleTypeModel>> getVehicleTypes() async {
    try {
      final response = await _client.dio.get(
        ApiConstants.vehicleTypes,
        queryParameters: {'only_active': 'true'},
      );
      final data = _client.extractData(response) as List<dynamic>;
      return data
          .whereType<Map<String, dynamic>>()
          .map(VehicleTypeModel.fromJson)
          .toList();
    } catch (e) {
      throw _client.parseError(e);
    }
  }

  Future<List<IncidentCategoryModel>> getIncidentCategories() async {
    try {
      final response = await _client.dio.get(
        ApiConstants.incidentCategories,
        queryParameters: {'only_active': 'true'},
      );
      final data = _client.extractData(response) as List<dynamic>;
      return data
          .whereType<Map<String, dynamic>>()
          .map(IncidentCategoryModel.fromJson)
          .toList();
    } catch (e) {
      throw _client.parseError(e);
    }
  }

  Future<PriceEstimateModel> estimatePrice({
    required int vehicleTypeId,
    required int incidentCategoryId,
    double distanceKm = 3,
    bool isNight = false,
  }) async {
    try {
      final response = await _client.dio.get(
        ApiConstants.estimatePrice,
        queryParameters: {
          'vehicle_type_id': vehicleTypeId,
          'incident_category_id': incidentCategoryId,
          'distance_km': distanceKm,
          'is_night': isNight,
        },
      );
      final data = _client.extractData(response) as Map<String, dynamic>;
      return PriceEstimateModel.fromJson(data);
    } catch (e) {
      throw _client.parseError(e);
    }
  }
}
