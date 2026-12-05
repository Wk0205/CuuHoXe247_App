import 'package:flutter/foundation.dart';
import '../../../core/storage/token_storage.dart';
import '../../../data/models/user_model.dart';
import '../../../data/services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  final AuthService _authService = AuthService();

  UserModel? _user;
  bool _isInitialized = false;
  bool _isLoading = false;

  UserModel? get user => _user;
  bool get isInitialized => _isInitialized;
  bool get isLoading => _isLoading;
  bool get isAuthenticated => _user != null;

  Future<void> initAuth() async {
    _isLoading = true;
    notifyListeners();
    try {
      final token = await TokenStorage.getAccessToken();
      if (token != null && token.isNotEmpty) {
        _user = await _authService.getMe();
      }
    } catch (_) {
      await TokenStorage.clearTokens();
      _user = null;
    } finally {
      _isInitialized = true;
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> login({
    required String identifier,
    required String password,
  }) async {
    _isLoading = true;
    notifyListeners();
    try {
      _user = await _authService.login(
        identifier: identifier,
        password: password,
      );
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> register(Map<String, dynamic> payload) async {
    _isLoading = true;
    notifyListeners();
    try {
      _user = await _authService.register(payload);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> refreshUser() async {
    try {
      _user = await _authService.getMe();
      notifyListeners();
    } catch (_) {}
  }

  Future<void> updateProfile({
    required String fullName,
    String? email,
  }) async {
    _user = await _authService.updateProfile(fullName: fullName, email: email);
    notifyListeners();
  }

  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    await _authService.changePassword(
      currentPassword: currentPassword,
      newPassword: newPassword,
    );
  }

  Future<void> logout() async {
    await _authService.logout();
    _user = null;
    notifyListeners();
  }
}
