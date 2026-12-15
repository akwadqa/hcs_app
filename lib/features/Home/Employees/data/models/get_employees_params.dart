import 'package:freezed_annotation/freezed_annotation.dart';

part 'get_employees_params.freezed.dart';

@freezed
abstract class GetEmployeesParams with _$GetEmployeesParams {
  const factory GetEmployeesParams({
    required String serviceType,
    required String date,
    required List<String> days,
    required String shift,
    required String? serviceCategory,
    required String? employeeName,
    required int page,
    required String? overtimeHours,
  }) = _GetEmployeesParams;
}
