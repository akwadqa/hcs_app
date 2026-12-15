import 'package:freezed_annotation/freezed_annotation.dart';

part 'drivers_model.freezed.dart';
part 'drivers_model.g.dart';

@freezed
abstract class Drivers with _$Drivers {
  const factory Drivers({
    @JsonKey(name: 'status_code') required int statusCode,
    @JsonKey(name: 'error') required int error,
    @JsonKey(name: 'message') required String message,
    @JsonKey(name: 'pagination') required Pagination pagination,
    @JsonKey(name: 'data') required List<Driver> data,
  }) = _Drivers;

  factory Drivers.fromJson(Map<String, dynamic> json) =>
      _$DriversFromJson(json);
}

@freezed
abstract class Driver with _$Driver {
  const factory Driver({
    @JsonKey(name: 'driver_id') required String driverId,
    @JsonKey(name: 'full_name') required String fullName,
  }) = _Driver;

  factory Driver.fromJson(Map<String, dynamic> json) => _$DriverFromJson(json);
}

@freezed
abstract class Pagination with _$Pagination {
  const factory Pagination({
    @JsonKey(name: 'page') required int page,
    @JsonKey(name: 'limit') required int limit,
    @JsonKey(name: 'total_items') required int totalItems,
    @JsonKey(name: 'total_pages') required int totalPages,
  }) = _Pagination;

  factory Pagination.fromJson(Map<String, dynamic> json) =>
      _$PaginationFromJson(json);
}
