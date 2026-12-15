// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'employees_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Employee _$EmployeeFromJson(Map<String, dynamic> json) => _Employee(
  name: json['name'] as String,
  employeeName: json['employee_name'] as String,
  designation: json['designation'] as String?,
  serviceCost: (json['service_cost'] as num).toInt(),
  shift: json['shift'] as String,
);

Map<String, dynamic> _$EmployeeToJson(_Employee instance) => <String, dynamic>{
  'name': instance.name,
  'employee_name': instance.employeeName,
  'designation': instance.designation,
  'service_cost': instance.serviceCost,
  'shift': instance.shift,
};
