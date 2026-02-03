import 'dart:async';
import 'package:get/get.dart';
import 'package:flutter_getx_boilerplate/api/api.dart';
import 'package:flutter_getx_boilerplate/models/models.dart';
import 'package:flutter_getx_boilerplate/shared/shared.dart';
import 'package:flutter_getx_boilerplate/routes/app_pages.dart';

class PaymentController extends GetxController {
  final ApiRepository apiRepository;
  PaymentController({required this.apiRepository});

  late BillTransaction transaction;
  var paymentStatus = PaymentStatus.pending.obs;

  Timer? _pollTimer;

  @override
  void onInit() {
    super.onInit();
    transaction = Get.arguments as BillTransaction;
    // Simulate QR generation or call API
    // generateQR();
    startPolling();
  }

  void startPolling() {
    _pollTimer = Timer.periodic(Duration(seconds: 3), (timer) {
      checkPaymentStatus();
    });
  }

  Future<void> checkPaymentStatus() async {
    // In a real app, call API to check status
    // final res = await apiRepository.verifyPayment(transaction.payment.id);

    // Simulating random success for demo
    // if (Random().nextInt(10) > 7) {
    //   paymentStatus.value = PaymentStatus.success;
    //   _pollTimer?.cancel();
    //   Get.offNamed(Routes.RECEIPT, arguments: transaction);
    // }
  }

  void markAsSuccess() {
    _pollTimer?.cancel();
    paymentStatus.value = PaymentStatus.success;
    Get.offNamed(Routes.RECEIPT, arguments: transaction);
  }

  @override
  void onClose() {
    _pollTimer?.cancel();
    super.onClose();
  }
}
