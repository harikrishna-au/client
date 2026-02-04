import 'package:json_annotation/json_annotation.dart';

part 'user_model.g.dart';

@JsonSerializable()
class User {
  final String id;
  final String email;
  final UserProfile profile;

  User({
    required this.id,
    required this.email,
    required this.profile,
  });

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
  Map<String, dynamic> toJson() => _$UserToJson(this);
}

@JsonSerializable()
class UserProfile {
  final String ownerName;
  final String businessName;
  final String businessType;
  final String phone;
  final String? gstin;
  final Address? address;

  UserProfile({
    required this.ownerName,
    required this.businessName,
    required this.businessType,
    required this.phone,
    this.gstin,
    this.address,
  });

  factory UserProfile.fromJson(Map<String, dynamic> json) =>
      _$UserProfileFromJson(json);
  Map<String, dynamic> toJson() => _$UserProfileToJson(this);
}

@JsonSerializable()
class Address {
  final String line1;
  final String? line2;
  final String city;
  final String state;
  final String stateCode;
  final String pincode;

  Address({
    required this.line1,
    this.line2,
    required this.city,
    required this.state,
    required this.stateCode,
    required this.pincode,
  });

  factory Address.fromJson(Map<String, dynamic> json) =>
      _$AddressFromJson(json);
  Map<String, dynamic> toJson() => _$AddressToJson(this);
}
