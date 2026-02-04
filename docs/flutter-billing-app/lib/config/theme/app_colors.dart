/// App Theme Configuration for BillKaro
/// Location: lib/config/theme/app_colors.dart
///
/// Design system colors following modern SaaS aesthetics

import 'package:flutter/material.dart';

class AppColors {
  // ==================== PRIMARY COLORS ====================
  static const Color primary = Color(0xFF2563EB);
  static const Color primaryLight = Color(0xFF3B82F6);
  static const Color primaryDark = Color(0xFF1D4ED8);
  static const Color primarySurface = Color(0xFFEFF6FF);
  
  // ==================== SECONDARY COLORS ====================
  static const Color secondary = Color(0xFF7C3AED);
  static const Color secondaryLight = Color(0xFF8B5CF6);
  static const Color secondaryDark = Color(0xFF6D28D9);
  
  // ==================== SEMANTIC COLORS ====================
  static const Color success = Color(0xFF10B981);
  static const Color successLight = Color(0xFFD1FAE5);
  static const Color successDark = Color(0xFF059669);
  
  static const Color warning = Color(0xFFF59E0B);
  static const Color warningLight = Color(0xFFFEF3C7);
  static const Color warningDark = Color(0xFFD97706);
  
  static const Color error = Color(0xFFEF4444);
  static const Color errorLight = Color(0xFFFEE2E2);
  static const Color errorDark = Color(0xFFDC2626);
  
  static const Color info = Color(0xFF3B82F6);
  static const Color infoLight = Color(0xFFDBEAFE);
  static const Color infoDark = Color(0xFF2563EB);
  
  // ==================== NEUTRAL COLORS ====================
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  
  static const Color background = Color(0xFFF8FAFC);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceVariant = Color(0xFFF1F5F9);
  
  static const Color textPrimary = Color(0xFF1E293B);
  static const Color textSecondary = Color(0xFF64748B);
  static const Color textTertiary = Color(0xFF94A3B8);
  static const Color textDisabled = Color(0xFFCBD5E1);
  
  static const Color border = Color(0xFFE2E8F0);
  static const Color borderLight = Color(0xFFF1F5F9);
  static const Color divider = Color(0xFFE2E8F0);
  
  // ==================== CHART COLORS ====================
  static const Color chartPrimary = Color(0xFF2563EB);
  static const Color chartSecondary = Color(0xFF10B981);
  static const Color chartTertiary = Color(0xFFF59E0B);
  static const Color chartBackground = Color(0xFF1E293B);
  static const Color chartGradientStart = Color(0xFF1E293B);
  static const Color chartGradientEnd = Color(0xFF334155);
  
  // ==================== STATUS COLORS ====================
  static const Color statusPaid = Color(0xFF10B981);
  static const Color statusPending = Color(0xFFF59E0B);
  static const Color statusPartial = Color(0xFF3B82F6);
  static const Color statusUnpaid = Color(0xFFEF4444);
  static const Color statusCancelled = Color(0xFF6B7280);
  static const Color statusDraft = Color(0xFF94A3B8);
  
  // ==================== BADGE COLORS ====================
  static const Color badgeProduct = Color(0xFF2563EB);
  static const Color badgeProductBg = Color(0xFFEFF6FF);
  static const Color badgeService = Color(0xFF7C3AED);
  static const Color badgeServiceBg = Color(0xFFF3E8FF);
  
  // ==================== PAYMENT METHOD COLORS ====================
  static const Color paymentCash = Color(0xFF10B981);
  static const Color paymentUpi = Color(0xFF2563EB);
  static const Color paymentCard = Color(0xFF7C3AED);
  static const Color paymentBank = Color(0xFF0EA5E9);
  static const Color paymentCredit = Color(0xFFF59E0B);
  
  // ==================== OVERLAY ====================
  static const Color overlay = Color(0x80000000);
  static const Color overlayLight = Color(0x40000000);
  
  // ==================== SHADOWS ====================
  static const Color shadowLight = Color(0x0A000000);
  static const Color shadowMedium = Color(0x14000000);
  static const Color shadowDark = Color(0x1F000000);

  // ==================== HELPER METHODS ====================
  
  /// Get status color by status string
  static Color getStatusColor(String status) {
    switch (status.toUpperCase()) {
      case 'PAID':
        return statusPaid;
      case 'PENDING':
        return statusPending;
      case 'PARTIAL':
        return statusPartial;
      case 'UNPAID':
        return statusUnpaid;
      case 'CANCELLED':
        return statusCancelled;
      case 'DRAFT':
        return statusDraft;
      default:
        return textSecondary;
    }
  }

  /// Get payment method color
  static Color getPaymentMethodColor(String method) {
    switch (method.toUpperCase()) {
      case 'CASH':
        return paymentCash;
      case 'UPI':
        return paymentUpi;
      case 'CARD':
        return paymentCard;
      case 'BANK_TRANSFER':
        return paymentBank;
      case 'CREDIT':
        return paymentCredit;
      default:
        return textSecondary;
    }
  }

  /// Get item type badge colors
  static Color getBadgeColor(String type) {
    return type.toUpperCase() == 'PRODUCT' ? badgeProduct : badgeService;
  }

  static Color getBadgeBackgroundColor(String type) {
    return type.toUpperCase() == 'PRODUCT' ? badgeProductBg : badgeServiceBg;
  }
}
