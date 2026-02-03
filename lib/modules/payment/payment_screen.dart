import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:flutter_getx_boilerplate/modules/payment/payment_controller.dart';
import 'package:flutter_getx_boilerplate/shared/shared.dart';

class PaymentScreen extends GetView<PaymentController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonWidget.appBar(
        context,
        'Payment',
        Icons.arrow_back,
        Colors.black,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Scan to Pay',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(
              '₹${controller.transaction.totalAmount.toStringAsFixed(0)}',
              style: TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue),
            ),
            SizedBox(height: 30),
            Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [BoxShadow(blurRadius: 10, color: Colors.black12)],
              ),
              child: QrImageView(
                data:
                    'upi://pay?pa=business@upi&pn=Business&am=${controller.transaction.totalAmount}',
                version: QrVersions.auto,
                size: 250.0,
              ),
            ),
            SizedBox(height: 40),
            Obx(() => Text(
                  'Status: ${controller.paymentStatus.value.toString().split('.').last.toUpperCase()}',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                )),
            SizedBox(height: 20),
            // Temporary button to simulate success
            TextButton(
              onPressed: () => controller.markAsSuccess(),
              child: Text('(Demo) Mark as Paid'),
            ),
          ],
        ),
      ),
    );
  }
}
