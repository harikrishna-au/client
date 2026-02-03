import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_getx_boilerplate/models/models.dart';
import 'package:flutter_getx_boilerplate/shared/shared.dart';
import 'package:flutter_getx_boilerplate/routes/app_pages.dart';
import 'package:intl/intl.dart';

class ReceiptScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final BillTransaction transaction = Get.arguments;

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: CommonWidget.appBar(
        context,
        'Receipt',
        Icons.close, // Or home icon
        Colors.black,
        callback: () => Get.offAllNamed(Routes.HOME),
      ),
      body: Center(
        child: Container(
          margin: EdgeInsets.all(20),
          padding: EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [BoxShadow(blurRadius: 10, color: Colors.black12)],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.check_circle, color: Colors.green, size: 60),
              SizedBox(height: 16),
              Text(
                'Payment Successful',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Text(
                DateFormat('dd MMM yyyy, hh:mm a')
                    .format(transaction.createdAt),
                style: TextStyle(color: Colors.grey),
              ),
              SizedBox(height: 30),
              Divider(),
              ...transaction.items
                  .map((item) => Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(item.name, style: TextStyle(fontSize: 16)),
                            Text('₹${item.price.toStringAsFixed(0)}',
                                style: TextStyle(fontSize: 16)),
                          ],
                        ),
                      ))
                  .toList(),
              Divider(),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Total Paid',
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  Text('₹${transaction.totalAmount.toStringAsFixed(0)}',
                      style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue)),
                ],
              ),
              SizedBox(height: 40),
              BorderButton(
                text: 'Back to Home',
                onPressed: () => Get.offAllNamed(Routes.HOME),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
