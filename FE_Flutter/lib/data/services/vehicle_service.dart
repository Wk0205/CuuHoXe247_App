import '../../core/constants/api_constants.dart';
import '../../core/network/dio_client.dart';
import '../models/vehicle_model.dart';

class VehicleService {
  final DioClient _client = DioClient();

  Future<List<VehicleModel>> getMyVehicles() async {
    try {
      final response = await _client.dio.get(ApiConstants.vehicles);
      final data = _client.extractData(response) as List<dynamic>;
      return data
          .whereType<Map<String, dynamic>>()
          .map(VehicleModel.fromJson)
          .toList();
    } catch (e) {
      throw _client.parseError(e);
    }
  }

  Future<VehicleModel> createVehicle(Map<String, dynamic> payload) async {
    try {
      final response = await _client.dio.post(
        ApiConstants.vehicles,
        data: payload,
      );
      final data = _client.extractData(response) as Map<String, dynamic>;
      return VehicleModel.fromJson(data);
    } catch (e) {
      throw _client.parseError(e);
    }
  }

  Future<VehicleModel> updateVehicle(int id, Map<String, dynamic> payload) async {
    try {
      final response = await _client.dio.put(
        '${ApiConstants.vehicles}/$id',
        data: payload,
      );
      final data = _client.extractData(response) as Map<String, dynamic>;
      return VehicleModel.fromJson(data);
    } catch (e) {
      throw _client.parseError(e);
    }
  }

  Future<void> deleteVehicle(int id) async {
    try {
      final response = await _client.dio.delete('${ApiConstants.vehicles}/$id');
      _client.extractData(response);
    } catch (e) {
      throw _client.parseError(e);
    }
  }
}
