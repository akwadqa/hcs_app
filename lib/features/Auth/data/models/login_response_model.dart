import 'dart:convert';

import 'package:freezed_annotation/freezed_annotation.dart';

part 'login_response_model.freezed.dart';
part 'login_response_model.g.dart';

LoginResponse loginResponseFromJson(String str) =>
    LoginResponse.fromJson(json.decode(str) as Map<String, dynamic>);

String loginResponseToJson(LoginResponse data) => json.encode(data.toJson());

@freezed
abstract class LoginResponse with _$LoginResponse {
  const factory LoginResponse({
    @JsonKey(name: 'message') required String message,
    @JsonKey(name: 'home_page') String? homePage,
    @JsonKey(name: 'full_name') String? fullName,
    @JsonKey(name: 'status_code') required int statusCode,
    @JsonKey(name: 'error') required int error,
    @JsonKey(name: 'data') Data? data,
  }) = _LoginResponse;

  factory LoginResponse.fromJson(Map<String, dynamic> json) =>
      _$LoginResponseFromJson(json);
}

@freezed
abstract class Data with _$Data {
  const factory Data({@JsonKey(name: 'token') required String token}) = _Data;

  factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);
}
