import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_getx_boilerplate/api/api.dart';
import 'package:flutter_getx_boilerplate/models/models.dart';
import 'package:flutter_getx_boilerplate/shared/shared.dart';

class UsersController extends GetxController {
  final ApiRepository apiRepository;
  UsersController({required this.apiRepository});

  var users = <BusinessUser>[].obs;
  var isLoading = true.obs;

  final GlobalKey<FormState> createUserFormKey = GlobalKey<FormState>();
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    getUsers();
  }

  Future<void> getUsers() async {
    isLoading.value = true;
    try {
      final res = await apiRepository.getUsers();
      if (res != null) {
        // Assuming res.data is List<BusinessUser>
        // Adjust based on actual response structure
        // users.assignAll(res.data);
      }
    } catch (e) {
      print(e);
      CommonWidget.toast('Failed to load users');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> createUser() async {
    if (createUserFormKey.currentState!.validate()) {
      try {
        // Call API to create user
        // await apiRepository.createUser(...)
        Get.back();
        CommonWidget.toast('User created successfully');
        getUsers();
      } catch (e) {
        CommonWidget.toast('Failed to create user');
      }
    }
  }

  @override
  void onClose() {
    usernameController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
