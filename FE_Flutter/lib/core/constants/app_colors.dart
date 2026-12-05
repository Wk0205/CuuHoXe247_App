import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Brand Primary
  static const Color primary = Color(0xFFFF4D2D);
  static const Color primaryDark = Color(0xFFD9361A);
  static const Color primarySoft = Color(0xFFFFEDE9);

  // Secondary Navy
  static const Color navy = Color(0xFF0F172A);
  static const Color navyLight = Color(0xFF1E293B);

  // Surfaces & Neutrals
  static const Color background = Color(0xFFF8FAFC);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color border = Color(0xFFE2E8F0);
  static const Color divider = Color(0xFFF1F5F9);

  // Text
  static const Color textPrimary = Color(0xFF0F172A);
  static const Color textSecondary = Color(0xFF475569);
  static const Color textMuted = Color(0xFF94A3B8);

  // Semantic & Rescue Status
  static const Color pending = Color(0xFFF59E0B);
  static const Color pendingBg = Color(0xFFFEF3C7);

  static const Color accepted = Color(0xFF2563EB);
  static const Color acceptedBg = Color(0xFFDBEAFE);

  static const Color onTheWay = Color(0xFF7C3AED);
  static const Color onTheWayBg = Color(0xFFEDE9FE);

  static const Color inProgress = Color(0xFFEA580C);
  static const Color inProgressBg = Color(0xFFFFEDD5);

  static const Color completed = Color(0xFF16A34A);
  static const Color completedBg = Color(0xFFDCFCE7);

  static const Color cancelled = Color(0xFFDC2626);
  static const Color cancelledBg = Color(0xFFFEE2E2);

  static const Color online = Color(0xFF10B981);
  static const Color offline = Color(0xFF64748B);
  static const Color star = Color(0xFFFBBF24);

  static Color statusColor(String status) {
    switch (status.toUpperCase()) {
      case 'PENDING':
        return pending;
      case 'ACCEPTED':
        return accepted;
      case 'ON_THE_WAY':
        return onTheWay;
      case 'IN_PROGRESS':
        return inProgress;
      case 'COMPLETED':
      case 'APPROVED':
      case 'PAID':
        return completed;
      case 'CANCELLED':
      case 'REJECTED':
      case 'FAILED':
        return cancelled;
      default:
        return textSecondary;
    }
  }

  static Color statusBgColor(String status) {
    switch (status.toUpperCase()) {
      case 'PENDING':
        return pendingBg;
      case 'ACCEPTED':
        return acceptedBg;
      case 'ON_THE_WAY':
        return onTheWayBg;
      case 'IN_PROGRESS':
        return inProgressBg;
      case 'COMPLETED':
      case 'APPROVED':
      case 'PAID':
        return completedBg;
      case 'CANCELLED':
      case 'REJECTED':
      case 'FAILED':
        return cancelledBg;
      default:
        return divider;
    }
  }
}
