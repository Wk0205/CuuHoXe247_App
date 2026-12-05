import 'package:intl/intl.dart';

class AppFormatters {
  AppFormatters._();

  static final NumberFormat _vndFormat = NumberFormat('#,###', 'vi_VN');
  static final DateFormat _dateTimeFormat = DateFormat('HH:mm • dd/MM/yyyy');
  static final DateFormat _dateOnlyFormat = DateFormat('dd/MM/yyyy');

  static String currency(num? amount) {
    if (amount == null) return '0 đ';
    return '${_vndFormat.format(amount.round())} đ';
  }

  static String dateTime(DateTime? dt) {
    if (dt == null) return '--';
    return _dateTimeFormat.format(dt.toLocal());
  }

  static String dateOnly(DateTime? dt) {
    if (dt == null) return '--';
    return _dateOnlyFormat.format(dt.toLocal());
  }

  static String distance(num? km) {
    if (km == null) return '-- km';
    return '${km.toStringAsFixed(1)} km';
  }

  static String rescueStatusLabel(String status) {
    switch (status.toUpperCase()) {
      case 'PENDING':
        return 'Đang tìm thợ';
      case 'ACCEPTED':
        return 'Đã nhận đơn';
      case 'ON_THE_WAY':
        return 'Đang di chuyển';
      case 'IN_PROGRESS':
        return 'Đang sửa chữa';
      case 'COMPLETED':
        return 'Hoàn thành';
      case 'CANCELLED':
        return 'Đã hủy';
      default:
        return status;
    }
  }

  static String approvalStatusLabel(String status) {
    switch (status.toUpperCase()) {
      case 'PENDING':
        return 'Chờ duyệt KYC';
      case 'APPROVED':
        return 'Đã xác minh';
      case 'REJECTED':
        return 'Bị từ chối';
      default:
        return status;
    }
  }

  static String quoteStatusLabel(String status) {
    switch (status.toUpperCase()) {
      case 'PENDING':
        return 'Chờ khách duyệt';
      case 'APPROVED':
        return 'Đã đồng ý';
      case 'REJECTED':
        return 'Đã từ chối';
      default:
        return status;
    }
  }

  static String paymentMethodLabel(String method) {
    switch (method.toUpperCase()) {
      case 'CASH':
        return 'Tiền mặt';
      case 'BANK_TRANSFER':
        return 'Chuyển khoản VietQR';
      case 'VNPAY':
        return 'Ví điện tử';
      default:
        return method;
    }
  }

  static double toDouble(dynamic value, {double fallback = 0.0}) {
    if (value == null) return fallback;
    if (value is num) return value.toDouble();
    return double.tryParse(value.toString()) ?? fallback;
  }

  static int toInt(dynamic value, {int fallback = 0}) {
    if (value == null) return fallback;
    if (value is int) return value;
    if (value is num) return value.toInt();
    return int.tryParse(value.toString()) ?? fallback;
  }

  static DateTime? toDateTime(dynamic value) {
    if (value == null) return null;
    if (value is DateTime) return value;
    return DateTime.tryParse(value.toString());
  }
}
