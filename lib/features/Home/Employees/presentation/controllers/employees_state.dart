import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hcs/features/Home/Employees/data/models/employees_model.dart';

part 'employees_state.freezed.dart';

/// `ServiceCategory.flexible.apiValue` (annotations need a constant).
const String _defaultServiceCategory = 'Flexible';

@freezed
abstract class EmployeesState with _$EmployeesState {
  const factory EmployeesState({
    @Default(1) int? currentEmployeesPage,
    @Default(AsyncLoading()) AsyncValue<List<Employee>> employees,
    @Default([]) List<Employee> selectedEmployees,
    @Default('') String employeeSearchedFor,
    @Default(_defaultServiceCategory) String serviceCategory,
    String? overtimeHours,
  }) = _EmployeesState;
}
