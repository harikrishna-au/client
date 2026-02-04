/// App Constants for BillKaro
/// Location: lib/core/constants/app_constants.dart
///
/// Contains all app-wide constants including Indian business rules

class AppConstants {
  // ==================== APP INFO ====================
  static const String appName = 'BillKaro';
  static const String appTagline = 'Simple Billing for Indian Businesses';
  static const String appVersion = '1.0.0';
  static const String buildNumber = '1';
  
  // ==================== API CONFIG ====================
  static const String baseUrl = 'https://api.billkaro.in/v1'; // Future API
  static const int apiTimeout = 30; // seconds
  static const int maxRetries = 3;
  
  // ==================== GST RATES ====================
  static const List<int> gstRates = [0, 5, 12, 18, 28];
  static const int defaultGstRate = 18;
  
  /// GST rate labels for display
  static const Map<int, String> gstRateLabels = {
    0: 'Exempt (0%)',
    5: '5% GST',
    12: '12% GST',
    18: '18% GST',
    28: '28% GST',
  };

  // ==================== INVOICE ====================
  static const String defaultInvoicePrefix = 'INV';
  static const int invoiceNumberPadding = 4; // INV/24-25/0001
  
  /// Invoice terms options
  static const List<Map<String, dynamic>> paymentTerms = [
    {'value': 0, 'label': 'Due on Receipt'},
    {'value': 7, 'label': 'Net 7 Days'},
    {'value': 15, 'label': 'Net 15 Days'},
    {'value': 30, 'label': 'Net 30 Days'},
    {'value': 45, 'label': 'Net 45 Days'},
    {'value': 60, 'label': 'Net 60 Days'},
  ];

  // ==================== PAYMENT METHODS ====================
  static const List<Map<String, String>> paymentMethods = [
    {'value': 'CASH', 'label': 'Cash', 'icon': 'payments'},
    {'value': 'UPI', 'label': 'UPI', 'icon': 'qr_code'},
    {'value': 'CARD', 'label': 'Card', 'icon': 'credit_card'},
    {'value': 'BANK_TRANSFER', 'label': 'Bank Transfer', 'icon': 'account_balance'},
    {'value': 'CHEQUE', 'label': 'Cheque', 'icon': 'receipt'},
    {'value': 'CREDIT', 'label': 'Credit', 'icon': 'schedule'},
  ];

  // ==================== ORDER/INVOICE STATUS ====================
  static const List<Map<String, dynamic>> orderStatuses = [
    {'value': 'DRAFT', 'label': 'Draft', 'color': 0xFF6B7280},
    {'value': 'PENDING', 'label': 'Pending', 'color': 0xFFF59E0B},
    {'value': 'PARTIAL', 'label': 'Partial', 'color': 0xFF3B82F6},
    {'value': 'PAID', 'label': 'Paid', 'color': 0xFF10B981},
    {'value': 'UNPAID', 'label': 'Unpaid', 'color': 0xFFEF4444},
    {'value': 'CANCELLED', 'label': 'Cancelled', 'color': 0xFF6B7280},
    {'value': 'REFUNDED', 'label': 'Refunded', 'color': 0xFF8B5CF6},
  ];

  // ==================== BUSINESS TYPES ====================
  static const List<Map<String, String>> businessTypes = [
    {'value': 'electronics', 'label': 'Electronics & Mobile'},
    {'value': 'retail', 'label': 'Retail / Kirana Store'},
    {'value': 'medical', 'label': 'Medical / Pharmacy'},
    {'value': 'garments', 'label': 'Garments & Apparel'},
    {'value': 'restaurant', 'label': 'Restaurant / Food'},
    {'value': 'salon', 'label': 'Salon & Beauty'},
    {'value': 'services', 'label': 'Services'},
    {'value': 'hardware', 'label': 'Hardware & Tools'},
    {'value': 'grocery', 'label': 'Grocery'},
    {'value': 'stationery', 'label': 'Stationery & Books'},
    {'value': 'automobile', 'label': 'Automobile'},
    {'value': 'other', 'label': 'Other'},
  ];

  // ==================== INDIAN STATES ====================
  static const List<Map<String, String>> indianStates = [
    {'code': '01', 'name': 'Jammu & Kashmir'},
    {'code': '02', 'name': 'Himachal Pradesh'},
    {'code': '03', 'name': 'Punjab'},
    {'code': '04', 'name': 'Chandigarh'},
    {'code': '05', 'name': 'Uttarakhand'},
    {'code': '06', 'name': 'Haryana'},
    {'code': '07', 'name': 'Delhi'},
    {'code': '08', 'name': 'Rajasthan'},
    {'code': '09', 'name': 'Uttar Pradesh'},
    {'code': '10', 'name': 'Bihar'},
    {'code': '11', 'name': 'Sikkim'},
    {'code': '12', 'name': 'Arunachal Pradesh'},
    {'code': '13', 'name': 'Nagaland'},
    {'code': '14', 'name': 'Manipur'},
    {'code': '15', 'name': 'Mizoram'},
    {'code': '16', 'name': 'Tripura'},
    {'code': '17', 'name': 'Meghalaya'},
    {'code': '18', 'name': 'Assam'},
    {'code': '19', 'name': 'West Bengal'},
    {'code': '20', 'name': 'Jharkhand'},
    {'code': '21', 'name': 'Odisha'},
    {'code': '22', 'name': 'Chhattisgarh'},
    {'code': '23', 'name': 'Madhya Pradesh'},
    {'code': '24', 'name': 'Gujarat'},
    {'code': '26', 'name': 'Dadra & Nagar Haveli and Daman & Diu'},
    {'code': '27', 'name': 'Maharashtra'},
    {'code': '29', 'name': 'Karnataka'},
    {'code': '30', 'name': 'Goa'},
    {'code': '31', 'name': 'Lakshadweep'},
    {'code': '32', 'name': 'Kerala'},
    {'code': '33', 'name': 'Tamil Nadu'},
    {'code': '34', 'name': 'Puducherry'},
    {'code': '35', 'name': 'Andaman & Nicobar Islands'},
    {'code': '36', 'name': 'Telangana'},
    {'code': '37', 'name': 'Andhra Pradesh'},
    {'code': '38', 'name': 'Ladakh'},
  ];

  /// Get state name from code
  static String? getStateName(String? code) {
    if (code == null) return null;
    try {
      return indianStates.firstWhere((s) => s['code'] == code)['name'];
    } catch (e) {
      return null;
    }
  }

  /// Get state code from name
  static String? getStateCode(String? name) {
    if (name == null) return null;
    try {
      return indianStates.firstWhere(
        (s) => s['name']!.toLowerCase() == name.toLowerCase()
      )['code'];
    } catch (e) {
      return null;
    }
  }

  // ==================== CATALOGUE ====================
  static const List<Map<String, String>> productCategories = [
    {'value': 'electronics', 'label': 'Electronics', 'icon': 'devices'},
    {'value': 'mobile', 'label': 'Mobile', 'icon': 'smartphone'},
    {'value': 'accessories', 'label': 'Accessories', 'icon': 'headphones'},
    {'value': 'appliances', 'label': 'Appliances', 'icon': 'kitchen'},
    {'value': 'computer', 'label': 'Computer', 'icon': 'computer'},
    {'value': 'clothing', 'label': 'Clothing', 'icon': 'checkroom'},
    {'value': 'grocery', 'label': 'Grocery', 'icon': 'shopping_basket'},
    {'value': 'medicine', 'label': 'Medicine', 'icon': 'medication'},
    {'value': 'hardware', 'label': 'Hardware', 'icon': 'hardware'},
    {'value': 'other', 'label': 'Other', 'icon': 'category'},
  ];

  static const List<Map<String, String>> serviceCategories = [
    {'value': 'repair', 'label': 'Repair', 'icon': 'build'},
    {'value': 'installation', 'label': 'Installation', 'icon': 'install_desktop'},
    {'value': 'maintenance', 'label': 'Maintenance', 'icon': 'settings'},
    {'value': 'consultation', 'label': 'Consultation', 'icon': 'support_agent'},
    {'value': 'design', 'label': 'Design', 'icon': 'brush'},
    {'value': 'delivery', 'label': 'Delivery', 'icon': 'local_shipping'},
    {'value': 'training', 'label': 'Training', 'icon': 'school'},
    {'value': 'other', 'label': 'Other', 'icon': 'miscellaneous_services'},
  ];

  static const List<String> productUnits = [
    'piece',
    'kg',
    'gram',
    'liter',
    'ml',
    'meter',
    'box',
    'pack',
    'dozen',
    'set',
    'pair',
  ];

  // ==================== UI CONSTANTS ====================
  static const double defaultPadding = 16.0;
  static const double smallPadding = 8.0;
  static const double largePadding = 24.0;
  
  static const double cardRadius = 12.0;
  static const double inputRadius = 8.0;
  static const double buttonRadius = 12.0;
  static const double chipRadius = 20.0;
  
  static const double buttonHeight = 56.0;
  static const double inputHeight = 56.0;
  
  static const int listPageSize = 20;
  static const int searchDebounceMs = 300;

  // ==================== STORAGE KEYS ====================
  static const String authTokenKey = 'auth_token';
  static const String userDataKey = 'user_data';
  static const String themeKey = 'theme_mode';
  static const String onboardingKey = 'onboarding_complete';
  static const String lastSyncKey = 'last_sync';

  // ==================== DATE FORMATS ====================
  static const String dateFormat = 'd MMM yyyy';
  static const String timeFormat = 'hh:mm a';
  static const String dateTimeFormat = 'd MMM yyyy, hh:mm a';
  static const String invoiceDateFormat = 'dd/MM/yyyy';

  // ==================== REGEX PATTERNS ====================
  static final RegExp phonePattern = RegExp(r'^(\+91|91)?[6-9]\d{9}$');
  static final RegExp emailPattern = RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
  static final RegExp gstinPattern = RegExp(r'^[0-3][0-9][A-Z]{5}[0-9]{4}[A-Z][0-9A-Z]Z[0-9A-Z]$');
  static final RegExp panPattern = RegExp(r'^[A-Z]{5}[0-9]{4}[A-Z]$');
  static final RegExp pincodePattern = RegExp(r'^[1-9][0-9]{5}$');
  static final RegExp ifscPattern = RegExp(r'^[A-Z]{4}0[A-Z0-9]{6}$');
}
