import 'package:freezed_annotation/freezed_annotation.dart';

part 'employees_model.freezed.dart';
part 'employees_model.g.dart';

/// An available employee.
///
/// Equality is by [employeeName] + [shift] only (not by every field).
@Freezed(equal: false)
abstract class Employee with _$Employee {
  const Employee._();

  const factory Employee({
    @JsonKey(name: 'name') required String name,
    @JsonKey(name: 'employee_name') required String employeeName,
    @JsonKey(name: 'designation') required String? designation,
    @JsonKey(name: 'service_cost') required int serviceCost,
    @JsonKey(name: 'shift') required String shift,
  }) = _Employee;

  factory Employee.fromJson(Map<String, dynamic> json) =>
      _$EmployeeFromJson(json);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Employee &&
          runtimeType == other.runtimeType &&
          employeeName == other.employeeName &&
          shift == other.shift;

  @override
  int get hashCode => employeeName.hashCode ^ shift.hashCode;
}

/// `service_type` query of `employee.employees`.
enum EmployeesServiceType {
  daily('Daily'),
  overtime('Overtime'),
  flexible('Flexible');

  const EmployeesServiceType(this.apiValue);

  final String apiValue;
}
