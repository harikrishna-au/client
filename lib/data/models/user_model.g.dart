// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

User _$UserFromJson(Map<String, dynamic> json) => User(
      id: json['id'] as String,
      email: json['email'] as String,
      profile: UserProfile.fromJson(json['profile'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$UserToJson(User instance) => <String, dynamic>{
      'id': instance.id,
      'email': instance.email,
      'profile': instance.profile,
    };

UserProfile _$UserProfileFromJson(Map<String, dynamic> json) => UserProfile(
      ownerName: json['ownerName'] as String,
      businessName: json['businessName'] as String,
      businessType: json['businessType'] as String,
      phone: json['phone'] as String,
      gstin: json['gstin'] as String?,
      address: json['address'] == null
          ? null
          : Address.fromJson(json['address'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$UserProfileToJson(UserProfile instance) =>
    <String, dynamic>{
      'ownerName': instance.ownerName,
      'businessName': instance.businessName,
      'businessType': instance.businessType,
      'phone': instance.phone,
      'gstin': instance.gstin,
      'address': instance.address,
    };

Address _$AddressFromJson(Map<String, dynamic> json) => Address(
      line1: json['line1'] as String,
      line2: json['line2'] as String?,
      city: json['city'] as String,
      state: json['state'] as String,
      stateCode: json['stateCode'] as String,
      pincode: json['pincode'] as String,
    );

Map<String, dynamic> _$AddressToJson(Address instance) => <String, dynamic>{
      'line1': instance.line1,
      'line2': instance.line2,
      'city': instance.city,
      'state': instance.state,
      'stateCode': instance.stateCode,
      'pincode': instance.pincode,
    };
