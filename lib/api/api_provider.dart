import 'package:flutter_getx_boilerplate/api/api_constants.dart';
import 'package:flutter_getx_boilerplate/api/base_provider.dart';
import 'package:flutter_getx_boilerplate/models/models.dart';
import 'package:get/get.dart';

class ApiProvider extends BaseProvider {
  Future<Response> login(String path, LoginRequest data) {
    return post(path, data.toJson());
  }

  Future<Response> register(String path, RegisterRequest data) {
    return post(path, data.toJson());
  }

  Future<Response> getUsers() {
    return get(ApiConstants.users);
  }

  // Billing
  Future<Response> getServices() {
    return get(ApiConstants.services);
  }

  Future<Response> createTransaction(BillTransaction transaction) {
    return post(ApiConstants.transactions, transaction.toJson());
  }

  // Payment
  Future<Response> generateQR(double amount, String transactionId) {
    return post(ApiConstants.qrGenerate,
        {'amount': amount, 'transaction_id': transactionId});
  }

  Future<Response> verifyPayment(String paymentId) {
    return get('${ApiConstants.paymentVerify}/$paymentId');
  }

  // Reports
  Future<Response> getDailyReport(String date) {
    return get('${ApiConstants.dailyReport}?date=$date');
  }
}
