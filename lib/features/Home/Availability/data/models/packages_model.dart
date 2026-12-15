import 'package:freezed_annotation/freezed_annotation.dart';

part 'packages_model.freezed.dart';
part 'packages_model.g.dart';

@freezed
abstract class PackagesData with _$PackagesData {
  const factory PackagesData({
    @JsonKey(name: 'id') required String id,
    @JsonKey(name: 'number_of_visits') int? numberOfVisits,
  }) = _PackagesData;

  factory PackagesData.fromJson(Map<String, dynamic> json) =>
      _$PackagesDataFromJson(json);
}

/// Package ids (`service_types` ids) the app checks for.
abstract class PackageIds {
  static const String daily = 'Daily';
  static const String deepClean = 'DeepClean';
}
