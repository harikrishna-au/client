import 'package:hive/hive.dart';

part 'service.g.dart';

@HiveType(typeId: 1)
class ServiceItem {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final double price;

  @HiveField(3)
  final String? variant;

  @HiveField(4)
  final bool isActive;

  ServiceItem({
    required this.id,
    required this.name,
    required this.price,
    this.variant,
    this.isActive = true,
  });

  factory ServiceItem.fromJson(Map<String, dynamic> json) {
    return ServiceItem(
      id: json['id'] as String,
      name: json['name'] as String,
      price: (json['price'] as num).toDouble(),
      variant: json['variant'] as String?,
      isActive: json['is_active'] ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'price': price,
      'variant': variant,
      'is_active': isActive,
    };
  }
}
