import 'dart:async';
import 'package:get/get.dart';

import 'package:flutter_getx_boilerplate/models/models.dart';
import 'package:flutter_getx_boilerplate/models/response/users_response.dart';

import 'api.dart';

class ApiRepository {
  ApiRepository({required this.apiProvider});

  final ApiProvider apiProvider;

  Future<LoginResponse?> login(LoginRequest data) async {
    final res = await apiProvider.login('/api/login', data);
    if (res.statusCode == 200) {
      return LoginResponse.fromJson(res.body);
    }
  }

  Future<RegisterResponse?> register(RegisterRequest data) async {
    final res = await apiProvider.register('/api/register', data);
    if (res.statusCode == 200) {
      return RegisterResponse.fromJson(res.body);
    }
  }

  Future<UsersResponse?> getUsers() async {
    final res = await apiProvider.getUsers();
    if (res.statusCode == 200) {
      return UsersResponse.fromJson(res.body);
    }
  }

  Future<Response> getServices() {
    return apiProvider.getServices();
  }

  Future<Response> createTransaction(BillTransaction transaction) {
    return apiProvider.createTransaction(transaction);
  }

  Future<Response> generateQR(double amount, String transactionId) {
    return apiProvider.generateQR(amount, transactionId);
  }

  Future<Response> verifyPayment(String paymentId) {
    return apiProvider.verifyPayment(paymentId);
  }

  Future<Response> getDailyReport(String date) {
    return apiProvider.getDailyReport(date);
  }
}
