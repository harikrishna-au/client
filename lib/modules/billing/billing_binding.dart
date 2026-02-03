import 'package:get/get.dart';
import 'package:flutter_getx_boilerplate/modules/billing/billing_controller.dart';

class BillingBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BillingController>(
      () => BillingController(apiRepository: Get.find()),
    );
  }
}
