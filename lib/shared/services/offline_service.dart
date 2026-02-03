import 'package:hive/hive.dart';
import 'package:flutter_getx_boilerplate/models/models.dart';

class OfflineService {
  static const String BOX_BILLS = 'bills_box';
  static const String BOX_SERVICES = 'services_box';

  Future<void> init() async {
    // Hive init should be done in main.dart
    // await Hive.openBox(BOX_BILLS);
    // await Hive.openBox(BOX_SERVICES);
  }

  Future<void> saveBillLocally(BillTransaction bill) async {
    var box = await Hive.openBox(BOX_BILLS);
    await box.put(bill.id, bill.toJson());
  }

  Future<List<BillTransaction>> getPendingBills() async {
    var box = await Hive.openBox(BOX_BILLS);
    List<BillTransaction> bills = [];
    for (var key in box.keys) {
      var json = box.get(key);
      bills.add(BillTransaction.fromJson(json)); // Ensure model has fromJson
    }
    return bills;
  }

  Future<void> clearSyncedBills() async {
    // logic to remove synced bills
  }
}
