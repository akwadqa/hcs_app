// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LoginResponse _$LoginResponseFromJson(Map<String, dynamic> json) =>
    _LoginResponse(
      message: json['message'] as String,
      homePage: json['home_page'] as String?,
      fullName: json['full_name'] as String?,
      statusCode: (json['status_code'] as num).toInt(),
      error: (json['error'] as num).toInt(),
      data: json['data'] == null
          ? null
          : Data.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$LoginResponseToJson(_LoginResponse instance) =>
    <String, dynamic>{
      'message': instance.message,
      'home_page': instance.homePage,
      'full_name': instance.fullName,
      'status_code': instance.statusCode,
      'error': instance.error,
      'data': instance.data,
    };

_Data _$DataFromJson(Map<String, dynamic> json) =>
    _Data(token: json['token'] as String);

Map<String, dynamic> _$DataToJson(_Data instance) => <String, dynamic>{
  'token': instance.token,
};
