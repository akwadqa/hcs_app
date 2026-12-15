// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'packages_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PackagesData _$PackagesDataFromJson(Map<String, dynamic> json) =>
    _PackagesData(
      id: json['id'] as String,
      numberOfVisits: (json['number_of_visits'] as num?)?.toInt(),
    );

Map<String, dynamic> _$PackagesDataToJson(_PackagesData instance) =>
    <String, dynamic>{
      'id': instance.id,
      'number_of_visits': instance.numberOfVisits,
    };
