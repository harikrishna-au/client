/// Currency Formatter Utility for Indian Rupee
/// Location: lib/core/utils/currency_formatter.dart
///
/// Usage:
/// CurrencyFormatter.format(12345.67) => "₹12,345.67"
/// CurrencyFormatter.formatCompact(1234567) => "₹12.35L"
/// CurrencyFormatter.formatIndian(1234567) => "₹12,34,567"

import 'package:intl/intl.dart';

class CurrencyFormatter {
  static const String rupeeSymbol = '₹';
  
  /// Standard format with 2 decimal places
  /// Example: 12345.67 => "₹12,345.67"
  static String format(num amount, {int decimals = 2}) {
    final formatter = NumberFormat.currency(
      locale: 'en_IN',
      symbol: rupeeSymbol,
      decimalDigits: decimals,
    );
    return formatter.format(amount);
  }

  /// Indian number system format (lakhs, crores)
  /// Example: 1234567 => "₹12,34,567"
  static String formatIndian(num amount, {int decimals = 2}) {
    // Indian numbering: 1,00,00,000 (1 crore)
    final isNegative = amount < 0;
    amount = amount.abs();
    
    String result;
    if (amount >= 10000000) {
      // Crores
      result = '${(amount / 10000000).toStringAsFixed(decimals)} Cr';
    } else if (amount >= 100000) {
      // Lakhs
      result = '${(amount / 100000).toStringAsFixed(decimals)} L';
    } else {
      // Standard Indian format
      final formatter = NumberFormat('#,##,##0.${List.filled(decimals, '0').join()}', 'en_IN');
      result = formatter.format(amount);
    }
    
    return '${isNegative ? '-' : ''}$rupeeSymbol$result';
  }

  /// Compact format for large amounts
  /// Example: 1234567 => "₹12.35L"
  static String formatCompact(num amount) {
    final isNegative = amount < 0;
    amount = amount.abs();
    
    String result;
    if (amount >= 10000000) {
      result = '${(amount / 10000000).toStringAsFixed(2)} Cr';
    } else if (amount >= 100000) {
      result = '${(amount / 100000).toStringAsFixed(2)} L';
    } else if (amount >= 1000) {
      result = '${(amount / 1000).toStringAsFixed(1)} K';
    } else {
      result = amount.toStringAsFixed(0);
    }
    
    return '${isNegative ? '-' : ''}$rupeeSymbol$result';
  }

  /// Format without decimals
  /// Example: 12345 => "₹12,345"
  static String formatWhole(num amount) {
    return format(amount, decimals: 0);
  }

  /// Parse Indian formatted string back to number
  /// Example: "₹12,34,567" => 1234567
  static double? parse(String value) {
    try {
      String cleaned = value
          .replaceAll(rupeeSymbol, '')
          .replaceAll(',', '')
          .replaceAll(' ', '')
          .replaceAll('Cr', '')
          .replaceAll('L', '')
          .replaceAll('K', '')
          .trim();
      
      double number = double.parse(cleaned);
      
      if (value.contains('Cr')) {
        number *= 10000000;
      } else if (value.contains('L')) {
        number *= 100000;
      } else if (value.contains('K')) {
        number *= 1000;
      }
      
      return number;
    } catch (e) {
      return null;
    }
  }

  /// Format for input field (no symbol, with commas)
  static String formatForInput(num amount) {
    final formatter = NumberFormat('#,##,##0.00', 'en_IN');
    return formatter.format(amount);
  }

  /// Get just the number part formatted
  static String formatNumber(num amount, {int decimals = 2}) {
    final formatter = NumberFormat('#,##,##0.${List.filled(decimals, '0').join()}', 'en_IN');
    return formatter.format(amount);
  }
}

/// Extension for easy formatting on num types
extension CurrencyExtension on num {
  String toRupees({int decimals = 2}) => CurrencyFormatter.format(this, decimals: decimals);
  String toRupeesCompact() => CurrencyFormatter.formatCompact(this);
  String toRupeesIndian({int decimals = 2}) => CurrencyFormatter.formatIndian(this, decimals: decimals);
}
