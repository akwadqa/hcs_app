import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hcs/features/Home/Availability/data/models/packages_model.dart';
import 'package:hcs/features/Home/Employees/data/models/employees_model.dart';
import 'package:hcs/src/enums/service_type.dart';

part 'service_config_state.freezed.dart';

/// `ShiftType.morning.apiValue` (annotations need a constant).
const String _defaultShift = 'Morning Shift';

@freezed
abstract class ServiceConfigState with _$ServiceConfigState {
  const ServiceConfigState._();

  const factory ServiceConfigState({
    String? selectedServiceType,
    @Default(_defaultShift) String selectedShiftType,
    @Default(false) bool isPartTime,
    PackagesData? selectedPackage,

    /// `yyyy-MM-dd`.
    @Default('') String selectedDate,
    @Default([]) List<PackagesData> packages,

    /// Status of the last `fetchPackages` call.
    @Default(AsyncLoading()) AsyncValue<void> packagesRequest,

    /// Lowercase English week day names, as sent to the API.
    @Default([]) List<String> selectedDays,
    @Default([]) List<String> submitOrderSelectedDays,
    @Default('') String firstVisitDate,
    @Default('') String lastVisitDate,
    List<DateTime>? generatedDates,
    @Default('') String? selectedPartTimeShift,

    /// Dates already locked with employees.
    List<DateTime>? assignedDates,

    /// Keys are `yyyy-MM-dd`.
    Map<String, List<Employee>>? assignedEmployeesPerDate,
    Map<String, String>? assignedShiftPerDate,
    Map<String, String>? assignedServiceCategory,
    int? remainingVisits,
    DateTime? selectedVisitDate,
  }) = _ServiceConfigState;

  bool get isOvertimeService =>
      selectedServiceType == ServiceType.overtime.apiValue;

  /// Single-date flow (On Call, Overtime); `false` only for Packages.
  bool get isDailyService =>
      selectedPackage?.id == PackageIds.daily ||
      ServiceType.fromApiValue(
            selectedServiceType ?? ServiceType.onCall.apiValue,
          ) !=
          ServiceType.packages;
}
