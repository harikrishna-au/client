import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_getx_boilerplate/modules/billing/billing_controller.dart';
import 'package:flutter_getx_boilerplate/models/models.dart'; // For PaymentMethod enum
import 'package:flutter_getx_boilerplate/shared/shared.dart';

class CreateBillScreen extends GetView<BillingController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonWidget.appBar(
        context,
        'Create Bill',
        Icons.arrow_back,
        Colors.black,
      ),
      body: Column(
        children: [
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return Center(child: CircularProgressIndicator());
              }
              return GridView.builder(
                padding: EdgeInsets.all(16),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 1.5,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                ),
                itemCount: controller.services.length,
                itemBuilder: (context, index) {
                  final service = controller.services[index];
                  return _buildServiceCard(service);
                },
              );
            }),
          ),
          _buildSummaryPanel(context),
        ],
      ),
    );
  }

  Widget _buildServiceCard(ServiceItem service) {
    return Obx(() {
      final quantity = controller.selectedItems[service] ?? 0;
      return GestureDetector(
        onTap: () => controller.addItem(service),
        child: Container(
          decoration: BoxDecoration(
            color: quantity > 0 ? ColorConstants.lightGray : Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: quantity > 0 ? Colors.blue : Colors.grey.shade300,
              width: 2,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 4,
                offset: Offset(0, 2),
              ),
            ],
          ),
          padding: EdgeInsets.all(12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                service.name,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 8),
              Text(
                '₹${service.price.toStringAsFixed(0)}',
                style: TextStyle(
                  color: Colors.green,
                  fontWeight: FontWeight.w600,
                ),
              ),
              if (quantity > 0) ...[
                SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    InkWell(
                      onTap: () => controller.removeItem(service),
                      child: Icon(Icons.remove_circle, color: Colors.red),
                    ),
                    SizedBox(width: 8),
                    Text(
                      '$quantity',
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                    ),
                    SizedBox(width: 8),
                    InkWell(
                      onTap: () => controller.addItem(service),
                      child: Icon(Icons.add_circle, color: Colors.green),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      );
    });
  }

  Widget _buildSummaryPanel(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: Offset(0, -5),
          ),
        ],
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Total Amount',
                  style: TextStyle(fontSize: 18, color: Colors.grey)),
              Obx(() => Text(
                    '₹${controller.totalAmount.toStringAsFixed(0)}',
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                  )),
            ],
          ),
          SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                  child: _paymentMethodButton(
                      PaymentMethod.cash, Icons.money, 'Cash')),
              SizedBox(width: 16),
              Expanded(
                  child: _paymentMethodButton(
                      PaymentMethod.online, Icons.qr_code, 'Online')),
            ],
          ),
          SizedBox(height: 20),
          BorderButton(
            text: 'Generate Bill',
            backgroundColor: ColorConstants
                .primaryAppColor, // Ensure this constant exists or use Colors.blue
            onPressed: () => controller.generateBill(),
          ),
        ],
      ),
    );
  }

  Widget _paymentMethodButton(
      PaymentMethod method, IconData icon, String label) {
    return Obx(() {
      final isSelected = controller.paymentMethod.value == method;
      return GestureDetector(
        onTap: () => controller.paymentMethod.value = method,
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected
                ? Colors.blue.withOpacity(0.1)
                : Colors.grey.shade100,
            border: Border.all(
              color: isSelected ? Colors.blue : Colors.transparent,
              width: 2,
            ),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            children: [
              Icon(icon, color: isSelected ? Colors.blue : Colors.grey),
              SizedBox(height: 4),
              Text(
                label,
                style: TextStyle(
                  color: isSelected ? Colors.blue : Colors.grey,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}
