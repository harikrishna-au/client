import 'dart:convert';
import 'package:flutter_getx_boilerplate/models/business_user.dart';

class LoginResponse {
  LoginResponse({
    required this.token,
    required this.user,
  });

  String token;
  BusinessUser user;

  factory LoginResponse.fromRawJson(String str) =>
      LoginResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory LoginResponse.fromJson(Map<String, dynamic> json) => LoginResponse(
        token: json["token"],
        user: BusinessUser.fromJson(json["user"]),
      );

  Map<String, dynamic> toJson() => {
        "token": token,
        "user": user.toJson(),
      };
}
