import '../../core/utils/formatters.dart';

class RescuerProfileModel {
  final int id;
  final int userId;
  final String garageName;
  final String address;
  final String supportedVehicleTypes;
  final String identityCardNumber;
  final String? businessLicenseNumber;
  final String? driverLicenseNumber;
  final String approvalStatus;
  final String? rejectionReason;
  final bool isOnline;
  final double? currentLat;
  final double? currentLng;
  final double serviceRadiusKm;
  final double commissionRate;
  final double ratingAvg;
  final int totalCompletedJobs;
  final double? distanceKm;
  final int? etaMinutes;
  final String? ownerName;
  final String? ownerPhone;

  RescuerProfileModel({
    required this.id,
    required this.userId,
    required this.garageName,
    required this.address,
    required this.supportedVehicleTypes,
    required this.identityCardNumber,
    this.businessLicenseNumber,
    this.driverLicenseNumber,
    required this.approvalStatus,
    this.rejectionReason,
    required this.isOnline,
    this.currentLat,
    this.currentLng,
    required this.serviceRadiusKm,
    required this.commissionRate,
    required this.ratingAvg,
    required this.totalCompletedJobs,
    this.distanceKm,
    this.etaMinutes,
    this.ownerName,
    this.ownerPhone,
  });

  factory RescuerProfileModel.fromJson(Map<String, dynamic> json) {
    final userObj = json['user'] is Map<String, dynamic> ? json['user'] : null;
    return RescuerProfileModel(
      id: AppFormatters.toInt(json['id']),
      userId: AppFormatters.toInt(json['user_id']),
      garageName: json['garage_name']?.toString() ?? '',
      address: json['address']?.toString() ?? '',
      supportedVehicleTypes: json['supported_vehicle_types']?.toString() ?? 'MOTORCYCLE,CAR_4_7',
      identityCardNumber: json['identity_card_number']?.toString() ?? '',
      businessLicenseNumber: json['business_license_number']?.toString(),
      driverLicenseNumber: json['driver_license_number']?.toString(),
      approvalStatus: json['approval_status']?.toString() ?? 'PENDING',
      rejectionReason: json['rejection_reason']?.toString(),
      isOnline: json['is_online'] == true || json['is_online'] == 1,
      currentLat: json['current_lat'] != null ? AppFormatters.toDouble(json['current_lat']) : null,
      currentLng: json['current_lng'] != null ? AppFormatters.toDouble(json['current_lng']) : null,
      serviceRadiusKm: AppFormatters.toDouble(json['service_radius_km'], fallback: 15),
      commissionRate: AppFormatters.toDouble(json['commission_rate'], fallback: 15),
      ratingAvg: AppFormatters.toDouble(json['rating_avg'], fallback: 5.0),
      totalCompletedJobs: AppFormatters.toInt(json['total_completed_jobs']),
      distanceKm: json['distance_km'] != null ? AppFormatters.toDouble(json['distance_km']) : null,
      etaMinutes: json['eta_minutes'] != null ? AppFormatters.toInt(json['eta_minutes']) : null,
      ownerName: userObj?['full_name']?.toString(),
      ownerPhone: userObj?['phone']?.toString(),
    );
  }
}

class RescuerEarningsModel {
  final int totalCompletedJobs;
  final int totalPaidJobs;
  final double grossRevenue;
  final double totalCommission;
  final double netEarning;
  final List<DailyEarningItem> dailyBreakdown;

  RescuerEarningsModel({
    required this.totalCompletedJobs,
    required this.totalPaidJobs,
    required this.grossRevenue,
    required this.totalCommission,
    required this.netEarning,
    required this.dailyBreakdown,
  });

  factory RescuerEarningsModel.fromJson(Map<String, dynamic> json) {
    final summary = json['summary'] is Map<String, dynamic>
        ? json['summary'] as Map<String, dynamic>
        : <String, dynamic>{};
    final list = json['daily_breakdown'] is List ? json['daily_breakdown'] as List : [];

    return RescuerEarningsModel(
      totalCompletedJobs: AppFormatters.toInt(summary['total_completed_jobs']),
      totalPaidJobs: AppFormatters.toInt(summary['total_paid_jobs']),
      grossRevenue: AppFormatters.toDouble(summary['gross_revenue']),
      totalCommission: AppFormatters.toDouble(summary['total_commission']),
      netEarning: AppFormatters.toDouble(summary['net_earning']),
      dailyBreakdown: list
          .whereType<Map<String, dynamic>>()
          .map(DailyEarningItem.fromJson)
          .toList(),
    );
  }
}

class DailyEarningItem {
  final String date;
  final int jobs;
  final double grossRevenue;
  final double netEarning;

  DailyEarningItem({
    required this.date,
    required this.jobs,
    required this.grossRevenue,
    required this.netEarning,
  });

  factory DailyEarningItem.fromJson(Map<String, dynamic> json) {
    return DailyEarningItem(
      date: json['date']?.toString() ?? '',
      jobs: AppFormatters.toInt(json['jobs']),
      grossRevenue: AppFormatters.toDouble(json['gross_revenue']),
      netEarning: AppFormatters.toDouble(json['net_earning']),
    );
  }
}
