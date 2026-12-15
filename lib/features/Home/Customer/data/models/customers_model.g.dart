// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customers_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Customers _$CustomersFromJson(Map<String, dynamic> json) => _Customers(
  customerId: json['customer_id'] as String,
  customerName: json['customer_name'] as String,
);

Map<String, dynamic> _$CustomersToJson(_Customers instance) =>
    <String, dynamic>{
      'customer_id': instance.customerId,
      'customer_name': instance.customerName,
    };
