import 'package:hcs/features/Home/Availability/presentation/controllers/availability_controller.dart';
import 'package:hcs/features/Home/Availability/presentation/utils/overtime_hours.dart';
import 'package:hcs/features/Home/Employees/data/models/employees_model.dart';
import 'package:hcs/features/Home/Employees/data/models/get_employees_params.dart';
import 'package:hcs/features/Home/Employees/data/repositories/employees_repository.dart';
import 'package:hcs/features/Home/Employees/presentation/controllers/employees_state.dart';
import 'package:intl/intl.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'employees_controller.g.dart';

/// Result of [EmployeesController.assignSelectedToRemainingVisits].
typedef EmployeesAssignResult = ({int assignedVisits, int missingVisits});

/// Available employees (search + pagination), service category, overtime
/// hours and the selected employees.
///
/// Known behavior kept on purpose: every update except a successful fetch
/// clears [EmployeesState.currentEmployeesPage].
@riverpod
class EmployeesController extends _$EmployeesController {
  static const int _firstPage = 1;
  static const String _apiDateFormat = 'yyyy-MM-dd';

  int _currentPage = _firstPage;
  int _totalPages = _firstPage;
  int _latestEmployeesRequest = 0;

  @override
  EmployeesState build() => const EmployeesState();

  bool get hasSelectedEmployees => state.selectedEmployees.isNotEmpty;

  void selectServiceCategory(String serviceCategory) {
    state = state.copyWith(
      serviceCategory: serviceCategory,
      currentEmployeesPage: null,
    );
  }

  void searchEmployee(String employeeName) {
    state = state.copyWith(
      employeeSearchedFor: employeeName,
      currentEmployeesPage: null,
    );
    fetchEmployees(page: _firstPage);
  }

  void setOvertimeHours(String overtimeHours) {
    state = state.copyWith(
      overtimeHours: overtimeHours,
      currentEmployeesPage: null,
    );
  }

  /// Back to the default hours of the selected shift.
  void resetOvertimeHours() {
    state = state.copyWith(overtimeHours: null, currentEmployeesPage: null);
  }

  void selectEmployee(Employee selectedEmployee) {
    final alreadySelected = state.selectedEmployees.any(
      (e) => e.employeeName == selectedEmployee.employeeName,
    );
    if (alreadySelected) return;
    state = state.copyWith(
      selectedEmployees: [...state.selectedEmployees, selectedEmployee],
      currentEmployeesPage: null,
    );
  }

  void clearSelectedEmployees() {
    state = state.copyWith(selectedEmployees: [], currentEmployeesPage: null);
  }

  void unSelectEmployee(Employee unSelectedEmployee) {
    final employees = [...state.selectedEmployees];
    final index = employees.indexWhere(
      (e) => e.employeeName == unSelectedEmployee.employeeName,
    );
    if (index != -1) employees.removeAt(index);
    state = state.copyWith(
      selectedEmployees: employees,
      currentEmployeesPage: null,
    );
  }

  /// Packages: locks the remaining visit dates with the selected employees,
  /// then clears the selection. Returns `null` when no date is left.
  EmployeesAssignResult? assignSelectedToRemainingVisits() {
    final availability = ref.read(availabilityControllerProvider.notifier);
    final remaining = availability.remainingVisits;
    if (remaining.isEmpty) return null;

    availability.assignEmployees(
      state.selectedEmployees,
      state.serviceCategory,
    );
    availability.submitSelectedDays();
    clearSelectedEmployees();

    return (
      assignedVisits: remaining.length,
      missingVisits: availability.missingVisits,
    );
  }

  /// Loads [page] with the current availability filters. Page 1 replaces
  /// the list, later pages are appended. Returns the loaded employees.
  Future<List<Employee>> fetchEmployees({
    bool showLoading = true,
    required int page,
  }) async {
    final repository = ref.read(employeesRepositoryProvider);
    final availability = ref.read(availabilityControllerProvider);
    final requestId = ++_latestEmployeesRequest;
    bool isOutdated() => !ref.mounted || requestId != _latestEmployeesRequest;

    if (page == _firstPage) {
      _currentPage = _firstPage;
      _totalPages = _firstPage;
    }
    if (showLoading) {
      state = state.copyWith(
        employees: const AsyncLoading(),
        currentEmployeesPage: null,
      );
    }

    final firstGeneratedDate = availability.generatedDates?.firstOrNull;
    final EmployeesServiceType serviceType;
    if (availability.isOvertimeService) {
      serviceType = EmployeesServiceType.overtime;
    } else if (availability.isDailyService) {
      serviceType = EmployeesServiceType.daily;
    } else {
      serviceType = EmployeesServiceType.flexible;
    }
    final params = GetEmployeesParams(
      serviceType: serviceType.apiValue,
      date: firstGeneratedDate != null
          ? DateFormat(_apiDateFormat).format(firstGeneratedDate)
          : availability.selectedDate,
      days: availability.selectedDays,
      shift: availability.selectedShiftType,
      serviceCategory: state.serviceCategory,
      employeeName: state.employeeSearchedFor,
      overtimeHours: availability.isOvertimeService
          ? OvertimeHours.resolve(
              shift: availability.selectedShiftType,
              entered: state.overtimeHours,
            )
          : null,
      page: page,
    );

    try {
      final response = await repository.getEmployees(
        getEmployeesParams: params,
      );
      if (isOutdated()) return [];

      final employees = response.data ?? [];
      _currentPage = response.pagination?.currentPage ?? _currentPage;
      _totalPages = response.pagination?.totalPages ?? _totalPages;

      state = state.copyWith(
        employees: AsyncData(
          page == _firstPage
              ? employees
              : [...?state.employees.value, ...employees],
        ),
        currentEmployeesPage: _currentPage,
      );
      return employees;
    } catch (e, st) {
      if (isOutdated()) return [];
      state = state.copyWith(
        employees: AsyncError(e, st),
        currentEmployeesPage: null,
      );
      return [];
    }
  }

  /// Returns `false` when there is no next page or it came back empty.
  Future<bool> onLoadMoreEmployees() async {
    if (_currentPage >= _totalPages) return false;
    final result = await fetchEmployees(
      showLoading: false,
      page: _currentPage + 1,
    );
    return result.isNotEmpty;
  }
}
