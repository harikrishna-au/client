import 'package:hive/hive.dart';
import 'package:flutter_getx_boilerplate/models/user_role.dart';

part 'business_user.g.dart';

@HiveType(typeId: 0)
class BusinessUser {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String username;

  @HiveField(2)
  final String businessId;

  @HiveField(3)
  final UserRole role;

  BusinessUser({
    required this.id,
    required this.username,
    required this.businessId,
    required this.role,
  });

  factory BusinessUser.fromJson(Map<String, dynamic> json) {
    return BusinessUser(
      id: json['id'] as String,
      username: json['username'] as String,
      businessId: json['business_id'] as String,
      role: UserRole.values.firstWhere(
        (e) => e.toString().split('.').last == json['role'],
        orElse: () => UserRole.staff,
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'username': username,
      'business_id': businessId,
      'role': role.toString().split('.').last,
    };
  }
}
