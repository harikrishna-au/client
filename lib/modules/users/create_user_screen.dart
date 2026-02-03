import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_getx_boilerplate/modules/users/users_controller.dart';
import 'package:flutter_getx_boilerplate/shared/shared.dart';

class CreateUserScreen extends GetView<UsersController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonWidget.appBar(
        context,
        'Create User',
        Icons.arrow_back,
        Colors.black,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: controller.createUserFormKey,
          child: Column(
            children: [
              InputField(
                controller: controller.usernameController,
                labelText: 'Username',
                placeholder: 'Enter Username',
                validator: (value) => value!.isEmpty ? 'Required' : null,
              ),
              CommonWidget.rowHeight(),
              InputField(
                controller: controller.passwordController,
                labelText: 'Password',
                placeholder: 'Enter Password',
                password: true,
                validator: (value) => value!.isEmpty ? 'Required' : null,
              ),
              CommonWidget.rowHeight(height: 40),
              BorderButton(
                text: 'Create User',
                onPressed: () => controller.createUser(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
