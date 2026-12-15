import 'package:easy_localization/easy_localization.dart';
import 'package:hcs/features/Home/Availability/data/models/packages_model.dart';
import 'package:hcs/features/Home/Availability/data/models/week_day.dart';
import 'package:hcs/features/Home/Availability/data/repositories/availability_repo.dart';
import 'package:hcs/features/Home/Availability/presentation/controllers/service_config_state.dart';
import 'package:hcs/features/Home/Employees/data/models/employees_model.dart';
import 'package:hcs/features/Home/Employees/data/models/order_summary.dart';
import 'package:hcs/src/enums/service_type.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'availability_controller.g.dart';

/// Central booking state: service type, package, shift, dates, week days and
/// the Packages visits (generated / assigned dates and employees per date).
@riverpod
class AvailabilityController extends _$AvailabilityController {
  static const String _apiDateFormat = 'yyyy-MM-dd';
  static const String _weekdayFormat = 'EEEE';
  static const String _partShiftMarker = 'Part';

  /// Maximum number of days scanned when generating visit dates.
  static const int _maxScannedDays = 365;

  int _latestPackagesRequest = 0;

  @override
  ServiceConfigState build() => const ServiceConfigState();

  // ------------------------------------------------
  // GETTERS
  // ------------------------------------------------
  int get assignedDatesCount => state.assignedDates?.length ?? 0;
  bool get hasRemainingDates => remainingVisits.isNotEmpty;

  int get requiredVisits => state.selectedPackage?.numberOfVisits ?? 0;

  int get selectedDatesCount => state.generatedDates?.length ?? 0;

  int get missingVisits => requiredVisits - assignedDatesCount;

  bool get hasUnassignedVisits => missingVisits > 0;

  /// Generated dates that are not assigned yet.
  List<DateTime> get remainingVisits {
    final assigned = state.assignedDates ?? [];
    final generated = state.generatedDates ?? [];
    return generated
        .where((d) => !assigned.any((a) => _isSameDay(a, d)))
        .toList();
  }

  // ------------------------------------------------
  // SELECTORS
  // ------------------------------------------------
  void selectService(String selectedServiceType) {
    state = state.copyWith(selectedServiceType: selectedServiceType);
  }

  void selectShift(String shift) {
    state = state.copyWith(selectedShiftType: shift);
    _generateDates();
  }

  void changePartTime(bool isPartTime) {
    state = state.copyWith(isPartTime: isPartTime);
    _generateDates();
  }

  void selectDate(String selectedDate) {
    state = state.copyWith(selectedDate: selectedDate);
    _generateDates();
  }

  void selectPackage(PackagesData package) {
    state = state.copyWith(selectedPackage: package);
    _generateDates();
  }

  /// [partTimeShift] is `Morning Shift` or `Evening Shift`.
  void selectPartTimeShift(String partTimeShift) {
    state = state.copyWith(selectedPartTimeShift: partTimeShift);
  }

  void selectVisitDate(DateTime date) {
    state = state.copyWith(selectedVisitDate: date);
  }

  // ------------------------------------------------
  // DAY SELECTION
  // ------------------------------------------------
  void toggleDaySelection(String day) {
    final days = [...state.selectedDays];
    // removes only the first occurrence (the list can hold duplicates)
    if (!days.remove(day)) days.add(day);
    state = state.copyWith(selectedDays: days);
    _generateDates();
  }

  void resetSelectedDays() {
    state = state.copyWith(
      selectedDays: [],
      generatedDates: [],
      firstVisitDate: '',
      lastVisitDate: '',
    );
  }

  void submitSelectedDays() {
    state = state.copyWith(
      submitOrderSelectedDays: [...state.selectedDays],
      selectedDays: [],
    );
  }

  void selectDayFromDate(DateTime date) {
    final day = _weekdayName(date);
    final newDays = (state.generatedDates ?? [])
        .map(_weekdayName)
        .toSet()
        .toList();
    // do not override existing user selections
    if (!state.selectedDays.contains(day) && newDays.isNotEmpty) {
      state = state.copyWith(selectedDays: [...state.selectedDays, day]);
    }
  }

  /// Sets the selected days from [dates]. The last date's day is appended a
  /// second time (kept as is).
  void updateSelectedDaysFromDates(List<DateTime> dates) {
    final lastDay = dates.lastOrNull;
    if (lastDay == null) return;
    final newDays = dates.map(_weekdayName).toSet().toList();
    state = state.copyWith(selectedDays: [...newDays, _weekdayName(lastDay)]);
  }

  // ------------------------------------------------
  // AUTO GENERATE DATES
  // ------------------------------------------------
  /// Starting the day after [ServiceConfigState.selectedDate], takes every
  /// day whose week day is selected until the package visits are reached
  /// (at most [_maxScannedDays] days). Assigned dates are kept.
  void _generateDates() {
    final days = state.selectedDays;
    final visits = requiredVisits;

    if (days.isEmpty || visits == 0) {
      state = state.copyWith(generatedDates: []);
      return;
    }

    final base = DateFormat(_apiDateFormat).tryParse(state.selectedDate);
    if (base == null) return;

    final assigned = [...?state.assignedDates]..sort();
    final slotsNeeded = visits - assigned.length;
    if (slotsNeeded <= 0) {
      // All slots filled, only show assigned
      state = state.copyWith(
        generatedDates: assigned,
        firstVisitDate: assigned.isNotEmpty ? format(assigned.first) : '',
        lastVisitDate: assigned.isNotEmpty ? format(assigned.last) : '',
      );
      return;
    }

    var scannedDays = 0;
    var current = base;
    final newDates = <DateTime>[];

    while (newDates.length < slotsNeeded && scannedDays < _maxScannedDays) {
      current = current.add(const Duration(days: 1));
      final weekdayName = WeekDay.fromWeekday(current.weekday).apiValue;

      if (days.contains(weekdayName)) {
        final isAssigned = assigned.any((d) => _isSameDay(d, current));
        if (!isAssigned && !_partTimeConflict(current)) {
          newDates.add(current);
        }
      }
      scannedDays++;
    }

    final combined = [...assigned, ...newDates]..sort();

    state = state.copyWith(
      generatedDates: combined,
      firstVisitDate: combined.isNotEmpty ? format(combined.first) : '',
      lastVisitDate: combined.isNotEmpty ? format(combined.last) : '',
    );
  }

  OrderSummary buildOrderSummary() {
    final assignedDates = [...?state.assignedDates]..sort();
    final employeesMap = state.assignedEmployeesPerDate ?? {};
    final shiftMap = state.assignedShiftPerDate ?? {};

    final visits = [
      for (final (index, date) in assignedDates.indexed)
        VisitSummary(
          visitNumber: index + 1,
          date: date,
          serviceCategory: state.assignedServiceCategory?[format(date)] ?? '',
          shiftType: shiftMap[format(date)] ?? state.selectedShiftType,
          employees: employeesMap[format(date)] ?? [],
        ),
    ];

    return OrderSummary(
      serviceCategory: state.selectedServiceType ?? '',
      serviceType: state.selectedPackage?.id ?? '',
      shiftType: state.selectedShiftType,
      visits: visits,
    );
  }

  // ------------------------------------------------
  // MANUAL DATE MANAGEMENT
  // ------------------------------------------------
  bool tryAddManualDate(DateTime date) {
    final list = [...?state.generatedDates];

    // cannot exceed required visits
    if (list.length >= requiredVisits) return false;

    // prevent duplicate date
    if (list.any((d) => _isSameDay(d, date))) return false;

    // part-time rule: can't add two visits same day
    if (_partTimeConflict(date)) return false;

    state = state.copyWith(generatedDates: [...list, date]..sort());
    return true;
  }

  void removeGeneratedDate(DateTime date) {
    state = state.copyWith(
      generatedDates: (state.generatedDates ?? [])
          .where((d) => !_isSameDay(d, date))
          .toList(),
    );
  }

  /// Replaces the unassigned dates with the calendar selection, capped at the
  /// remaining slots.
  void updateManualSelection(List<DateTime> selected) {
    final assigned = state.assignedDates ?? [];
    final slotsLeft = requiredVisits - assigned.length;

    var clean =
        selected
            .where(
              (d) =>
                  !_partTimeConflict(d) &&
                  !assigned.any((a) => _isSameDay(a, d)),
            )
            .toSet()
            .toList()
          ..sort();
    if (clean.length > slotsLeft) {
      clean = clean.take(slotsLeft).toList();
    }
    state = state.copyWith(generatedDates: [...assigned, ...clean]..sort());
    updateSelectedDaysFromDates(selected);
  }

  // ------------------------------------------------
  // EMPLOYEES PER DATE
  // ------------------------------------------------
  /// Locks the remaining dates with [employees] (or the employees already
  /// added to those dates) and [serviceCategory].
  void assignEmployees(List<Employee> employees, String serviceCategory) {
    final remaining = remainingVisits;
    if (remaining.isEmpty) return;

    final assignedEmployees = {...?state.assignedEmployeesPerDate};
    final assignedShift = {...?state.assignedShiftPerDate};
    final assignedServiceCategory = {...?state.assignedServiceCategory};
    final shift = state.selectedShiftType.contains(_partShiftMarker)
        ? state.selectedPartTimeShift ?? ''
        : state.selectedShiftType;

    for (final date in remaining) {
      final key = format(date);
      if (assignedEmployees[key]?.isEmpty ?? true) {
        assignedEmployees[key] = employees;
      }
      assignedShift[key] = shift;
      assignedServiceCategory[key] = serviceCategory;
    }

    state = state.copyWith(
      assignedDates: [...?state.assignedDates, ...remaining]..sort(),
      assignedEmployeesPerDate: assignedEmployees,
      assignedShiftPerDate: assignedShift,
      assignedServiceCategory: assignedServiceCategory,
      generatedDates: (state.generatedDates ?? [])
          .where((d) => !remaining.any((r) => _isSameDay(r, d)))
          .toList(),
    );
  }

  void addEmployeeToCurrentDates(Employee employee) {
    final currentDates = remainingVisits;
    final updatedEmployeesMap = {...?state.assignedEmployeesPerDate};

    for (final date in currentDates) {
      final key = format(date);
      final list = updatedEmployeesMap[key] ?? [];
      if (!list.any((e) => e.employeeName == employee.employeeName)) {
        updatedEmployeesMap[key] = [...list, employee];
      }
    }

    state = state.copyWith(
      assignedEmployeesPerDate: updatedEmployeesMap,
      assignedShiftPerDate: {
        ...?state.assignedShiftPerDate,
        for (final d in currentDates) format(d): state.selectedShiftType,
      },
    );
  }

  void removeEmployeeFromCurrentDates(Employee employee) {
    final updatedEmployeesMap = {...?state.assignedEmployeesPerDate};

    for (final date in remainingVisits) {
      final key = format(date);
      updatedEmployeesMap[key] = (updatedEmployeesMap[key] ?? [])
          .where((e) => e.name != employee.name)
          .toList();
    }

    state = state.copyWith(assignedEmployeesPerDate: updatedEmployeesMap);
  }

  // ------------------------------------------------
  // RESET
  // ------------------------------------------------
  void cleanAfterApply() {
    state = state.copyWith();
  }

  void resetSelectionsOnFilterChange() {
    state = state.copyWith(selectedDays: []);
  }

  /// Clears dates, days and assignments. Service type, shift, part-time
  /// shift, package and visit date are kept.
  void resetAllSelections() {
    state = state.copyWith(
      selectedDays: [],
      selectedDate: '',
      generatedDates: [],
      firstVisitDate: '',
      lastVisitDate: '',
      assignedDates: [],
      assignedEmployeesPerDate: {},
      assignedShiftPerDate: {},
      assignedServiceCategory: {},
    );
  }

  void resetAll() {
    state = build();
  }

  // ------------------------------------------------
  // HELPERS
  // ------------------------------------------------
  bool _isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  /// Lowercase English week day of [date] (formatted with the current locale).
  String _weekdayName(DateTime date) =>
      DateFormat(_weekdayFormat).format(date).toLowerCase();

  bool _partTimeConflict(DateTime date) {
    if (!state.isPartTime) return false;
    return (state.generatedDates ?? []).any((d) => _isSameDay(d, date));
  }

  String format(DateTime d) => DateFormat(_apiDateFormat).format(d);

  /// Used only by the unused `DaysSelectionScreen`. Compares capitalized day
  /// names with the lowercase [ServiceConfigState.selectedDays] (kept as is).
  void calculateVisitDates() {
    final pkg = state.selectedPackage;
    final selectedDays = state.selectedDays;

    if (pkg == null || selectedDays.isEmpty) {
      state = state.copyWith(
        generatedDates: [],
        firstVisitDate: '',
        lastVisitDate: '',
      );
      return;
    }

    final requiredVisits = pkg.numberOfVisits ?? 0;
    if (requiredVisits == 0) return;

    final generated = <DateTime>[];
    var current = DateTime.now();

    while (generated.length < requiredVisits) {
      final weekdayName = DateFormat(_weekdayFormat).format(current);
      if (selectedDays.contains(weekdayName)) {
        generated.add(DateTime(current.year, current.month, current.day));
      }
      current = current.add(const Duration(days: 1));
    }

    generated.sort();

    state = state.copyWith(
      generatedDates: generated,
      firstVisitDate: format(generated.first),
      lastVisitDate: format(generated.last),
    );
  }

  // ------------------------------------------------
  // FETCH PACKAGES
  // ------------------------------------------------
  /// Resets shift, date and days, then (Packages only) loads the packages and
  /// selects the first one.
  Future<void> fetchPackages() async {
    final isDailyService = state.isDailyService;

    state = state.copyWith(
      packagesRequest: const AsyncLoading(),
      selectedShiftType: ShiftType.morning.apiValue,
      selectedDate: format(DateTime.now()),
      selectedDays: [],
      firstVisitDate: '',
      lastVisitDate: '',
      generatedDates: [],
    );
    if (isDailyService) return;

    final repository = ref.read(availabilityRepositoryProvider);
    final requestId = ++_latestPackagesRequest;
    bool isOutdated() => !ref.mounted || requestId != _latestPackagesRequest;

    try {
      final packages = await repository.getPackages();
      if (isOutdated()) return;

      if (state.selectedServiceType == ServiceType.packages.apiValue) {
        final filtered = packages
            .where((e) => e.numberOfVisits != null)
            .toList();
        state = state.copyWith(
          packages: filtered,
          selectedPackage: filtered.firstOrNull ?? state.selectedPackage,
          packagesRequest: const AsyncData(null),
        );
      } else {
        final daily =
            packages.where((e) => e.id == PackageIds.daily).firstOrNull ??
            packages.firstOrNull;
        state = state.copyWith(
          packages: packages,
          selectedPackage: daily ?? state.selectedPackage,
          packagesRequest: const AsyncData(null),
        );
      }

      _generateDates();
    } catch (e, st) {
      if (isOutdated()) return;
      state = state.copyWith(packagesRequest: AsyncError(e, st));
    }
  }
}
