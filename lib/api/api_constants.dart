class ApiConstants {
  static const baseUrl = 'https://reqres.in';

  // Auth
  static const login = '/api/auth/login';
  static const users = '/api/users';

  // Billing
  static const services = '/api/services';
  static const transactions = '/api/transactions';

  // Payment
  static const qrGenerate = '/api/payments/qr';
  static const paymentVerify = '/api/payments/verify';

  // Reports
  static const dailyReport = '/api/reports/daily';
  static const monthlyReport = '/api/reports/monthly';
}
