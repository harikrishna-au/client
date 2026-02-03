import 'package:flutter/material.dart';
import 'package:flutter_getx_boilerplate/modules/home/tabs/admin_dashboard.dart';

import 'package:get/get.dart';
import 'package:flutter_getx_boilerplate/modules/home/home_controller.dart';

class HomeScreen extends GetView<HomeController> {
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => false,
      child: Obx(() => _buildWidget()),
    );
  }

  Widget _buildWidget() {
    return Scaffold(
      appBar: AppBar(
        title: Text('Billing App'),
        actions: [
          IconButton(
              onPressed: () => controller.signout(), icon: Icon(Icons.logout))
        ],
      ),
      body: Obx(() {
        // Mock role check or use real data
        // For demo, we can toggle or default to Admin
        final isStaff = false; // TODO: Get from controller.user.value?.role

        if (controller.user.value == null)
          return Center(child: CircularProgressIndicator());

        // Simple role check based on mock data logic or just hardcode for demo for now
        // Assuming we want to show mostly Admin features as per prompt Rebranding to Billing Admin
        return AdminDashboard();
        // return StaffDashboard();
      }),
    );
  }
}
