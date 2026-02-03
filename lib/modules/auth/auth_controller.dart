import 'package:flutter/material.dart';
import 'package:flutter_getx_boilerplate/api/api.dart';
import 'package:flutter_getx_boilerplate/models/models.dart';
import 'package:flutter_getx_boilerplate/routes/app_pages.dart';
import 'package:flutter_getx_boilerplate/shared/shared.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthController extends GetxController {
  final ApiRepository apiRepository;
  AuthController({required this.apiRepository});

  final GlobalKey<FormState> loginFormKey = GlobalKey<FormState>();
  final loginUsernameController = TextEditingController(text: 'admin');
  final loginPasswordController = TextEditingController(text: 'admin');

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  void login(BuildContext context) async {
    AppFocus.unfocus(context);
    if (loginFormKey.currentState!.validate()) {
      final res = await apiRepository.login(
        LoginRequest(
          username: loginUsernameController.text,
          password: loginPasswordController.text,
        ),
      );

      final prefs = Get.find<SharedPreferences>();
      if (res != null && res.token.isNotEmpty) {
        prefs.setString(StorageConstants.token, res.token);

        // Save user to Hive
        // var box = await Hive.openBox<BusinessUser>('currentUser');
        // await box.put('user', res.user);

        // Role based navigation
        if (res.user.role == UserRole.admin) {
          Get.offAllNamed(Routes.HOME); // TODO: Redirect to Admin Dashboard
        } else {
          Get.offAllNamed(Routes.HOME); // TODO: Redirect to Staff Dashboard
        }
      }
    }
  }

  @override
  void onClose() {
    super.onClose();
    loginUsernameController.dispose();
    loginPasswordController.dispose();
  }
}
