import 'package:get/get.dart';
import 'package:flutter_getx_boilerplate/modules/payment/payment_controller.dart';

class PaymentBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PaymentController>(
      () => PaymentController(apiRepository: Get.find()),
    );
  }
}
