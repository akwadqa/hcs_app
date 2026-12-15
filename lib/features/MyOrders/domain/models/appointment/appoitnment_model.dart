import 'package:freezed_annotation/freezed_annotation.dart';

part 'appoitnment_model.freezed.dart';
part 'appoitnment_model.g.dart';

@freezed
abstract class AppointmentModel with _$AppointmentModel {
  const factory AppointmentModel({
    @JsonKey(name: 'status_code') required int statusCode,
    @JsonKey(name: 'error') required int error,
    @JsonKey(name: 'message') required String message,
    @JsonKey(name: 'pagination') required Pagination pagination,
    @JsonKey(name: 'data') required List<Appointment> data,
  }) = _AppointmentModel;

  factory AppointmentModel.fromJson(Map<String, dynamic> json) =>
      _$AppointmentModelFromJson(json);
}

@freezed
abstract class Appointment with _$Appointment {
  const factory Appointment({
    @JsonKey(name: 'log_id') required String logId,
    @JsonKey(name: 'employee') required String employee,
    @JsonKey(name: 'date') required String date,
    @JsonKey(name: 'service_type') required String serviceType,
    @JsonKey(name: 'service_shift') required String serviceShift,
    @JsonKey(name: 'driver_status') String? driverStatus,
    @JsonKey(name: 'log_status') required String logStatus,
    @JsonKey(name: 'creation') String? creation,
    @JsonKey(name: 'employee_name') required String employeeName,
    @JsonKey(name: 'supervisor_name') required String? supervisorName,
  }) = _Appointment;

  factory Appointment.fromJson(Map<String, dynamic> json) =>
      _$AppointmentFromJson(json);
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
