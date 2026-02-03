import 'package:flutter/material.dart';
import 'package:flutter_getx_boilerplate/shared/shared.dart';
import 'package:get/get.dart';
import 'package:flutter_getx_boilerplate/routes/app_pages.dart';

class AdminDashboard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Admin Dashboard',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          SizedBox(height: 20),
          _buildSummaryCard('Today\'s Revenue', '₹25,000', Colors.green),
          SizedBox(height: 16),
          _buildSummaryCard('Monthly Revenue', '₹4,50,000', Colors.blue),
          SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                  child: _buildSummaryCard('Bills Today', '42', Colors.orange)),
              SizedBox(width: 16),
              Expanded(
                  child: _buildSummaryCard('Active Staff', '5', Colors.purple)),
            ],
          ),
          SizedBox(height: 24),
          Text('Quick Actions',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          SizedBox(height: 16),
          Wrap(
            spacing: 16,
            runSpacing: 16,
            children: [
              _buildActionButton(
                  context, 'Manage Users', Icons.people, Routes.USERS),
              _buildActionButton(context, 'Reports', Icons.bar_chart,
                  null), // TODO: Add reports route
              _buildActionButton(context, 'Settings', Icons.settings, null),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryCard(String title, String value, Color color) {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
        border: Border(left: BorderSide(color: color, width: 4)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: TextStyle(color: Colors.grey)),
          SizedBox(height: 8),
          Text(value,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildActionButton(
      BuildContext context, String title, IconData icon, String? route) {
    return GestureDetector(
      onTap: () {
        if (route != null) Get.toNamed(route);
      },
      child: Container(
        width: MediaQuery.of(context).size.width / 2.3, // Approximate grid
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: ColorConstants.lightGray,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Icon(icon, size: 32, color: ColorConstants.black),
            SizedBox(height: 8),
            Text(title,
                style: TextStyle(
                    color: ColorConstants.black, fontWeight: FontWeight.w600)),
          ],
        ),
      ),
    );
  }
}
