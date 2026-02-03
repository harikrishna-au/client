import 'package:get/get.dart';
import 'package:flutter_getx_boilerplate/modules/users/users_controller.dart';

class UsersBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<UsersController>(
      () => UsersController(apiRepository: Get.find()),
    );
  }
}
