import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_getx_boilerplate/api/api.dart';
import 'package:flutter_getx_boilerplate/models/models.dart';
import 'package:flutter_getx_boilerplate/shared/shared.dart';
import 'package:flutter_getx_boilerplate/routes/app_pages.dart';

class BillingController extends GetxController {
  final ApiRepository apiRepository;
  BillingController({required this.apiRepository});

  var services = <ServiceItem>[].obs;
  var selectedItems = <ServiceItem, int>{}.obs; // Item -> Quantity
  var isLoading = true.obs;
  var paymentMethod = PaymentMethod.cash.obs;

  double get totalAmount {
    double total = 0;
    selectedItems.forEach((item, quantity) {
      total += item.price * quantity;
    });
    return total;
  }

  @override
  void onInit() {
    super.onInit();
    getServices();
  }

  Future<void> getServices() async {
    isLoading.value = true;
    try {
      final res = await apiRepository.getServices();
      // Dummy data for now if API fails or returns empty
      if (services.isEmpty) {
        services.addAll([
          ServiceItem(
              id: '1', name: 'Consultation', price: 500, isActive: true),
          ServiceItem(id: '2', name: 'X-Ray', price: 1200, isActive: true),
          ServiceItem(id: '3', name: 'Blood Test', price: 300, isActive: true),
        ]);
      }
    } catch (e) {
      print(e);
      // Fallback dummy data
      services.addAll([
        ServiceItem(id: '1', name: 'Consultation', price: 500, isActive: true),
        ServiceItem(id: '2', name: 'X-Ray', price: 1200, isActive: true),
      ]);
    } finally {
      isLoading.value = false;
    }
  }

  void addItem(ServiceItem item) {
    if (selectedItems.containsKey(item)) {
      selectedItems[item] = selectedItems[item]! + 1;
    } else {
      selectedItems[item] = 1;
    }
  }

  void removeItem(ServiceItem item) {
    if (selectedItems.containsKey(item)) {
      if (selectedItems[item]! > 1) {
        selectedItems[item] = selectedItems[item]! - 1;
      } else {
        selectedItems.remove(item);
      }
    }
  }

  Future<void> generateBill() async {
    if (selectedItems.isEmpty) {
      CommonWidget.toast('Please select at least one item');
      return;
    }

    try {
      final transaction = BillTransaction(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        items: selectedItems.keys
            .toList(), // Note: This structure simplifies quantity logic, ideally should list individual instances or have quantity in model
        totalAmount: totalAmount,
        payment: Payment(
            id: 'pay_${DateTime.now().millisecondsSinceEpoch}',
            method: paymentMethod.value,
            status: PaymentStatus.pending,
            amount: totalAmount),
        createdAt: DateTime.now(),
        createdByUserId: 'current_user_id', // TODO: Get from AuthService
      );

      // await apiRepository.createTransaction(transaction);

      if (paymentMethod.value == PaymentMethod.online) {
        Get.toNamed(Routes.PAYMENT, arguments: transaction);
      } else {
        // Cash payment success immediately
        Get.offNamed(Routes.RECEIPT, arguments: transaction);
      }
    } catch (e) {
      CommonWidget.toast('Failed to generate bill');
    }
  }
}
