/// Validators Utility for Indian Formats
/// Location: lib/core/utils/validators.dart
///
/// Validates Indian phone numbers, GSTIN, PAN, Pincode, etc.

class Validators {
  // ==================== PHONE NUMBER ====================
  
  /// Validate Indian mobile number
  /// Valid: +91 98765 43210, 9876543210, +919876543210
  static bool isValidPhone(String? phone) {
    if (phone == null || phone.isEmpty) return false;
    
    // Remove spaces and special characters except +
    String cleaned = phone.replaceAll(RegExp(r'[\s\-\(\)]'), '');
    
    // Pattern for Indian mobile numbers
    // Starts with +91 or 91 or just 10 digits starting with 6-9
    final pattern = RegExp(r'^(\+91|91)?[6-9]\d{9}$');
    return pattern.hasMatch(cleaned);
  }

  /// Format phone number for display
  /// Example: 9876543210 => "+91 98765 43210"
  static String formatPhone(String phone) {
    String cleaned = phone.replaceAll(RegExp(r'[\s\-\(\)\+]'), '');
    
    // Remove country code if present
    if (cleaned.startsWith('91') && cleaned.length == 12) {
      cleaned = cleaned.substring(2);
    }
    
    if (cleaned.length == 10) {
      return '+91 ${cleaned.substring(0, 5)} ${cleaned.substring(5)}';
    }
    return phone;
  }

  // ==================== EMAIL ====================
  
  /// Validate email address
  static bool isValidEmail(String? email) {
    if (email == null || email.isEmpty) return false;
    
    final pattern = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$'
    );
    return pattern.hasMatch(email);
  }

  // ==================== GSTIN ====================
  
  /// Validate GSTIN (Goods and Services Tax Identification Number)
  /// Format: 22AAAAA0000A1Z5
  /// - 2 digits: State code (01-38)
  /// - 10 chars: PAN number
  /// - 1 digit: Entity number
  /// - 1 char: Z (default)
  /// - 1 char: Checksum
  static bool isValidGstin(String? gstin) {
    if (gstin == null || gstin.isEmpty) return false;
    
    String cleaned = gstin.toUpperCase().replaceAll(' ', '');
    
    if (cleaned.length != 15) return false;
    
    // Pattern for GSTIN
    final pattern = RegExp(
      r'^[0-3][0-9][A-Z]{5}[0-9]{4}[A-Z][0-9A-Z]Z[0-9A-Z]$'
    );
    
    if (!pattern.hasMatch(cleaned)) return false;
    
    // Validate state code (01-38)
    final stateCode = int.tryParse(cleaned.substring(0, 2));
    if (stateCode == null || stateCode < 1 || stateCode > 38) return false;
    
    return true;
  }

  /// Extract state code from GSTIN
  static String? getStateFromGstin(String? gstin) {
    if (!isValidGstin(gstin)) return null;
    return gstin!.substring(0, 2);
  }

  /// Extract PAN from GSTIN
  static String? getPanFromGstin(String? gstin) {
    if (!isValidGstin(gstin)) return null;
    return gstin!.substring(2, 12);
  }

  // ==================== PAN ====================
  
  /// Validate PAN (Permanent Account Number)
  /// Format: AAAAA0000A
  /// - 5 letters (4th char indicates holder type)
  /// - 4 digits
  /// - 1 letter (checksum)
  static bool isValidPan(String? pan) {
    if (pan == null || pan.isEmpty) return false;
    
    String cleaned = pan.toUpperCase().replaceAll(' ', '');
    
    if (cleaned.length != 10) return false;
    
    final pattern = RegExp(r'^[A-Z]{5}[0-9]{4}[A-Z]$');
    return pattern.hasMatch(cleaned);
  }

  /// Get PAN holder type
  static String? getPanHolderType(String? pan) {
    if (!isValidPan(pan)) return null;
    
    final typeChar = pan![3].toUpperCase();
    switch (typeChar) {
      case 'A': return 'Association of Persons (AOP)';
      case 'B': return 'Body of Individuals (BOI)';
      case 'C': return 'Company';
      case 'F': return 'Firm/LLP';
      case 'G': return 'Government';
      case 'H': return 'HUF';
      case 'L': return 'Local Authority';
      case 'J': return 'Artificial Juridical Person';
      case 'P': return 'Individual';
      case 'T': return 'Trust';
      default: return 'Unknown';
    }
  }

  // ==================== PINCODE ====================
  
  /// Validate Indian Pincode (6 digits, first digit 1-9)
  static bool isValidPincode(String? pincode) {
    if (pincode == null || pincode.isEmpty) return false;
    
    String cleaned = pincode.replaceAll(' ', '');
    
    if (cleaned.length != 6) return false;
    
    final pattern = RegExp(r'^[1-9][0-9]{5}$');
    return pattern.hasMatch(cleaned);
  }

  // ==================== BANK ====================
  
  /// Validate IFSC Code (11 chars: 4 letters + 0 + 6 alphanumeric)
  static bool isValidIfsc(String? ifsc) {
    if (ifsc == null || ifsc.isEmpty) return false;
    
    String cleaned = ifsc.toUpperCase().replaceAll(' ', '');
    
    if (cleaned.length != 11) return false;
    
    final pattern = RegExp(r'^[A-Z]{4}0[A-Z0-9]{6}$');
    return pattern.hasMatch(cleaned);
  }

  /// Validate Bank Account Number (9-18 digits typically)
  static bool isValidAccountNumber(String? accountNumber) {
    if (accountNumber == null || accountNumber.isEmpty) return false;
    
    String cleaned = accountNumber.replaceAll(' ', '');
    
    if (cleaned.length < 9 || cleaned.length > 18) return false;
    
    final pattern = RegExp(r'^[0-9]+$');
    return pattern.hasMatch(cleaned);
  }

  // ==================== GENERAL ====================
  
  /// Check if string is not empty
  static bool isRequired(String? value) {
    return value != null && value.trim().isNotEmpty;
  }

  /// Check minimum length
  static bool minLength(String? value, int min) {
    return value != null && value.length >= min;
  }

  /// Check maximum length
  static bool maxLength(String? value, int max) {
    return value == null || value.length <= max;
  }

  /// Check if value is a valid number
  static bool isNumeric(String? value) {
    if (value == null || value.isEmpty) return false;
    return double.tryParse(value) != null;
  }

  /// Check if value is a positive number
  static bool isPositiveNumber(String? value) {
    if (!isNumeric(value)) return false;
    return double.parse(value!) > 0;
  }

  // ==================== HSN/SAC CODES ====================
  
  /// Validate HSN Code (4, 6, or 8 digits)
  static bool isValidHsnCode(String? hsn) {
    if (hsn == null || hsn.isEmpty) return false;
    
    String cleaned = hsn.replaceAll(' ', '');
    
    if (![4, 6, 8].contains(cleaned.length)) return false;
    
    final pattern = RegExp(r'^[0-9]+$');
    return pattern.hasMatch(cleaned);
  }

  /// Validate SAC Code (6 digits starting with 99)
  static bool isValidSacCode(String? sac) {
    if (sac == null || sac.isEmpty) return false;
    
    String cleaned = sac.replaceAll(' ', '');
    
    if (cleaned.length != 6) return false;
    
    final pattern = RegExp(r'^99[0-9]{4}$');
    return pattern.hasMatch(cleaned);
  }

  // ==================== FORM FIELD VALIDATORS ====================
  // These return error messages or null (for use with TextFormField)
  
  static String? validateRequired(String? value, [String fieldName = 'This field']) {
    if (!isRequired(value)) {
      return '$fieldName is required';
    }
    return null;
  }

  static String? validatePhone(String? value) {
    if (value == null || value.isEmpty) return null; // Optional field
    if (!isValidPhone(value)) {
      return 'Enter a valid 10-digit mobile number';
    }
    return null;
  }

  static String? validateRequiredPhone(String? value) {
    if (!isRequired(value)) {
      return 'Phone number is required';
    }
    if (!isValidPhone(value)) {
      return 'Enter a valid 10-digit mobile number';
    }
    return null;
  }

  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) return null; // Optional field
    if (!isValidEmail(value)) {
      return 'Enter a valid email address';
    }
    return null;
  }

  static String? validateGstin(String? value) {
    if (value == null || value.isEmpty) return null; // Optional field
    if (!isValidGstin(value)) {
      return 'Enter a valid 15-character GSTIN';
    }
    return null;
  }

  static String? validatePan(String? value) {
    if (value == null || value.isEmpty) return null; // Optional field
    if (!isValidPan(value)) {
      return 'Enter a valid 10-character PAN';
    }
    return null;
  }

  static String? validatePincode(String? value) {
    if (value == null || value.isEmpty) return null; // Optional field
    if (!isValidPincode(value)) {
      return 'Enter a valid 6-digit pincode';
    }
    return null;
  }

  static String? validatePrice(String? value) {
    if (!isRequired(value)) {
      return 'Price is required';
    }
    if (!isPositiveNumber(value)) {
      return 'Enter a valid price greater than 0';
    }
    return null;
  }

  static String? validateQuantity(String? value) {
    if (!isRequired(value)) {
      return 'Quantity is required';
    }
    final qty = int.tryParse(value!);
    if (qty == null || qty < 0) {
      return 'Enter a valid quantity';
    }
    return null;
  }
}
