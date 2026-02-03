import 'package:hive/hive.dart';

part 'payment.g.dart';

enum PaymentMethod { cash, online }

enum PaymentStatus { pending, success, failed }

@HiveType(typeId: 2)
class Payment {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final PaymentMethod method;

  @HiveField(2)
  final PaymentStatus status;

  @HiveField(3)
  final double amount;

  @HiveField(4)
  final String? transactionRef;

  Payment({
    required this.id,
    required this.method,
    required this.status,
    required this.amount,
    this.transactionRef,
  });

  factory Payment.fromJson(Map<String, dynamic> json) {
    return Payment(
      id: json['id'] as String,
      method: PaymentMethod.values.firstWhere(
        (e) => e.toString().split('.').last == json['method'],
      ),
      status: PaymentStatus.values.firstWhere(
        (e) => e.toString().split('.').last == json['status'],
      ),
      amount: (json['amount'] as num).toDouble(),
      transactionRef: json['transaction_ref'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'method': method.toString().split('.').last,
      'status': status.toString().split('.').last,
      'amount': amount,
      'transaction_ref': transactionRef,
    };
  }
}
