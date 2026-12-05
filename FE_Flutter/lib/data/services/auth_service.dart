import '../../core/constants/api_constants.dart';
import '../../core/network/dio_client.dart';
import '../../core/storage/token_storage.dart';
import '../models/user_model.dart';

class AuthService {
  final DioClient _client = DioClient();

  Future<UserModel> login({
    required String identifier,
    required String password,
  }) async {
    try {
      final response = await _client.dio.post(
        ApiConstants.login,
        data: {
          'identifier': identifier.trim(),
          'password': password,
        },
      );
      final data = _client.extractData(response) as Map<String, dynamic>;
      await TokenStorage.saveTokens(
        accessToken: data['accessToken'].toString(),
        refreshToken: data['refreshToken']?.toString(),
      );
      return UserModel.fromJson(data['user'] as Map<String, dynamic>);
    } catch (e) {
      throw _client.parseError(e);
    }
  }

  Future<UserModel> register(Map<String, dynamic> payload) async {
    try {
      final response = await _client.dio.post(
        ApiConstants.register,
        data: payload,
      );
      final data = _client.extractData(response) as Map<String, dynamic>;
      await TokenStorage.saveTokens(
        accessToken: data['accessToken'].toString(),
        refreshToken: data['refreshToken']?.toString(),
      );
      return UserModel.fromJson(data['user'] as Map<String, dynamic>);
    } catch (e) {
      throw _client.parseError(e);
    }
  }

  Future<UserModel> getMe() async {
    try {
      final response = await _client.dio.get(ApiConstants.me);
      final data = _client.extractData(response) as Map<String, dynamic>;
      return UserModel.fromJson(data);
    } catch (e) {
      throw _client.parseError(e);
    }
  }

  Future<UserModel> updateProfile({
    required String fullName,
    String? email,
  }) async {
    try {
      final response = await _client.dio.patch(
        ApiConstants.updateProfile,
        data: {
          'full_name': fullName.trim(),
          if (email != null) 'email': email.trim(),
        },
      );
      final data = _client.extractData(response) as Map<String, dynamic>;
      return UserModel.fromJson(data);
    } catch (e) {
      throw _client.parseError(e);
    }
  }

  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    try {
      final response = await _client.dio.patch(
        ApiConstants.changePassword,
        data: {
          'current_password': currentPassword,
          'new_password': newPassword,
        },
      );
      _client.extractData(response);
    } catch (e) {
      throw _client.parseError(e);
    }
  }

  Future<void> logout() async {
    await TokenStorage.clearTokens();
  }
}
