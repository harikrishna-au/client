/// Date Formatter Utility for Indian Format
/// Location: lib/core/utils/date_formatter.dart
///
/// Usage:
/// DateFormatter.format(date) => "24 Oct 2024"
/// DateFormatter.formatWithTime(date) => "24 Oct 2024, 02:30 PM"
/// DateFormatter.formatRelative(date) => "2 hours ago"

import 'package:intl/intl.dart';

class DateFormatter {
  // Indian date format: DD MMM YYYY
  static const String defaultDateFormat = 'd MMM yyyy';
  static const String shortDateFormat = 'd MMM';
  static const String fullDateFormat = 'd MMMM yyyy';
  static const String numericDateFormat = 'dd/MM/yyyy';
  
  // Time formats (12-hour with AM/PM)
  static const String timeFormat = 'hh:mm a';
  static const String timeFormatShort = 'h:mm a';
  
  // Combined formats
  static const String dateTimeFormat = 'd MMM yyyy, hh:mm a';
  static const String dateTimeFormatShort = 'd MMM, h:mm a';

  /// Format date as "24 Oct 2024"
  static String format(DateTime date) {
    return DateFormat(defaultDateFormat).format(date);
  }

  /// Format date as "24 Oct"
  static String formatShort(DateTime date) {
    return DateFormat(shortDateFormat).format(date);
  }

  /// Format date as "24 October 2024"
  static String formatFull(DateTime date) {
    return DateFormat(fullDateFormat).format(date);
  }

  /// Format date as "24/10/2024"
  static String formatNumeric(DateTime date) {
    return DateFormat(numericDateFormat).format(date);
  }

  /// Format time as "02:30 PM"
  static String formatTime(DateTime date) {
    return DateFormat(timeFormat).format(date);
  }

  /// Format as "24 Oct 2024, 02:30 PM"
  static String formatWithTime(DateTime date) {
    return DateFormat(dateTimeFormat).format(date);
  }

  /// Format as "24 Oct, 2:30 PM"
  static String formatWithTimeShort(DateTime date) {
    return DateFormat(dateTimeFormatShort).format(date);
  }

  /// Format relative time ("2 hours ago", "Yesterday", etc.)
  static String formatRelative(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inSeconds < 60) {
      return 'Just now';
    } else if (difference.inMinutes < 60) {
      final mins = difference.inMinutes;
      return '$mins ${mins == 1 ? 'minute' : 'minutes'} ago';
    } else if (difference.inHours < 24) {
      final hours = difference.inHours;
      return '$hours ${hours == 1 ? 'hour' : 'hours'} ago';
    } else if (difference.inDays == 1) {
      return 'Yesterday';
    } else if (difference.inDays < 7) {
      final days = difference.inDays;
      return '$days ${days == 1 ? 'day' : 'days'} ago';
    } else if (difference.inDays < 30) {
      final weeks = (difference.inDays / 7).floor();
      return '$weeks ${weeks == 1 ? 'week' : 'weeks'} ago';
    } else if (difference.inDays < 365) {
      final months = (difference.inDays / 30).floor();
      return '$months ${months == 1 ? 'month' : 'months'} ago';
    } else {
      return format(date);
    }
  }

  /// Format for invoice/order display
  static String formatForInvoice(DateTime date) {
    return DateFormat('dd/MM/yyyy').format(date);
  }

  /// Get financial year string (e.g., "2024-25")
  static String getFinancialYear(DateTime date) {
    final year = date.month >= 4 ? date.year : date.year - 1;
    return '$year-${(year + 1) % 100}';
  }

  /// Get current financial year
  static String get currentFinancialYear => getFinancialYear(DateTime.now());

  /// Check if date is today
  static bool isToday(DateTime date) {
    final now = DateTime.now();
    return date.year == now.year && 
           date.month == now.month && 
           date.day == now.day;
  }

  /// Check if date is yesterday
  static bool isYesterday(DateTime date) {
    final yesterday = DateTime.now().subtract(const Duration(days: 1));
    return date.year == yesterday.year && 
           date.month == yesterday.month && 
           date.day == yesterday.day;
  }

  /// Format for grouping (Today, Yesterday, or date)
  static String formatForGrouping(DateTime date) {
    if (isToday(date)) {
      return 'Today';
    } else if (isYesterday(date)) {
      return 'Yesterday';
    } else {
      return format(date);
    }
  }

  /// Parse ISO string to DateTime
  static DateTime? parseIso(String? isoString) {
    if (isoString == null || isoString.isEmpty) return null;
    try {
      return DateTime.parse(isoString);
    } catch (e) {
      return null;
    }
  }

  /// Format duration (e.g., "2 hours", "30 mins")
  static String formatDuration(int? minutes) {
    if (minutes == null) return 'N/A';
    
    if (minutes < 60) {
      return '$minutes mins';
    } else if (minutes < 1440) {
      final hours = minutes / 60;
      if (hours == hours.toInt()) {
        return '${hours.toInt()} ${hours.toInt() == 1 ? 'hour' : 'hours'}';
      }
      return '${hours.toStringAsFixed(1)} hours';
    } else {
      final days = minutes / 1440;
      if (days == days.toInt()) {
        return '${days.toInt()} ${days.toInt() == 1 ? 'day' : 'days'}';
      }
      return '${days.toStringAsFixed(1)} days';
    }
  }

  /// Get greeting based on time of day
  static String getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) {
      return 'Good Morning';
    } else if (hour < 17) {
      return 'Good Afternoon';
    } else {
      return 'Good Evening';
    }
  }
}

/// Extension for easy formatting on DateTime
extension DateFormatterExtension on DateTime {
  String toIndianDate() => DateFormatter.format(this);
  String toIndianDateTime() => DateFormatter.formatWithTime(this);
  String toRelative() => DateFormatter.formatRelative(this);
  String toInvoiceDate() => DateFormatter.formatForInvoice(this);
}
