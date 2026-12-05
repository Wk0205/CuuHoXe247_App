import '../../core/utils/formatters.dart';
import 'rescuer_model.dart';

class UserModel {
  final int id;
  final String fullName;
  final String phone;
  final String? email;
  final String role;
  final String? avatarUrl;
  final bool isActive;
  final RescuerProfileModel? rescuerProfile;

  UserModel({
    required this.id,
    required this.fullName,
    required this.phone,
    this.email,
    required this.role,
    this.avatarUrl,
    this.isActive = true,
    this.rescuerProfile,
  });

  bool get isCustomer => role.toUpperCase() == 'CUSTOMER';
  bool get isRescuer => role.toUpperCase() == 'RESCUER';
  bool get isAdmin => role.toUpperCase() == 'ADMIN';

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: AppFormatters.toInt(json['id']),
      fullName: json['full_name']?.toString() ?? '',
      phone: json['phone']?.toString() ?? '',
      email: json['email']?.toString(),
      role: json['role']?.toString() ?? 'CUSTOMER',
      avatarUrl: json['avatar_url']?.toString(),
      isActive: json['is_active'] == true || json['is_active'] == 1,
      rescuerProfile: json['rescuerProfile'] is Map<String, dynamic>
          ? RescuerProfileModel.fromJson(json['rescuerProfile'])
          : null,
    );
  }
}
