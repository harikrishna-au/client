import 'package:flutter/material.dart';
import 'package:flutter_getx_boilerplate/shared/shared.dart';
import 'package:get/get.dart';
import 'package:flutter_getx_boilerplate/routes/app_pages.dart';

class StaffDashboard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Welcome, Staff',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          SizedBox(height: 30),
          GestureDetector(
            onTap: () => Get.toNamed(Routes.CREATE_BILL),
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(vertical: 40),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                    colors: [ColorConstants.secondaryAppColor, Colors.green]),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                      color: Colors.green.withOpacity(0.3),
                      blurRadius: 15,
                      offset: Offset(0, 5))
                ],
              ),
              child: Column(
                children: [
                  Icon(Icons.receipt_long, size: 60, color: Colors.white),
                  SizedBox(height: 10),
                  Text('Create New Bill',
                      style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.white)),
                ],
              ),
            ),
          ),
          SizedBox(height: 30),
          Text('Today\'s Activity',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          SizedBox(height: 16),
          _buildActivityItem('Bill #1023', '₹500', '10:30 AM', Colors.green),
          _buildActivityItem('Bill #1024', '₹1200', '11:15 AM', Colors.green),
          _buildActivityItem(
              'Bill #1025', '₹300', '11:45 AM', Colors.blue), // Online
        ],
      ),
    );
  }

  Widget _buildActivityItem(
      String id, String amount, String time, Color color) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 5)],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(id, style: TextStyle(fontWeight: FontWeight.bold)),
              Text(time, style: TextStyle(color: Colors.grey, fontSize: 12)),
            ],
          ),
          Text(amount,
              style: TextStyle(
                  fontWeight: FontWeight.bold, fontSize: 16, color: color)),
        ],
      ),
    );
  }
}
