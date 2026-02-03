import 'package:hive/hive.dart';
import 'package:flutter_getx_boilerplate/models/service.dart';
import 'package:flutter_getx_boilerplate/models/payment.dart';

part 'transaction.g.dart';

@HiveType(typeId: 3)
class BillTransaction {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final List<ServiceItem> items;

  @HiveField(2)
  final double totalAmount;

  @HiveField(3)
  final Payment payment;

  @HiveField(4)
  final DateTime createdAt;

  @HiveField(5)
  final String createdByUserId;

  BillTransaction({
    required this.id,
    required this.items,
    required this.totalAmount,
    required this.payment,
    required this.createdAt,
    required this.createdByUserId,
  });

  factory BillTransaction.fromJson(Map<String, dynamic> json) {
    return BillTransaction(
      id: json['id'] as String,
      items:
          (json['items'] as List).map((i) => ServiceItem.fromJson(i)).toList(),
      totalAmount: (json['total_amount'] as num).toDouble(),
      payment: Payment.fromJson(json['payment']),
      createdAt: DateTime.parse(json['created_at']),
      createdByUserId: json['created_by_user_id'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'items': items.map((i) => i.toJson()).toList(),
      'total_amount': totalAmount,
      'payment': payment.toJson(),
      'created_at': createdAt.toIso8601String(),
      'created_by_user_id': createdByUserId,
    };
  }
}
