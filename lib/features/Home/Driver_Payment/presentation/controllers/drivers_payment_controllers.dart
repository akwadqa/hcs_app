import 'package:hcs/features/Home/Availability/presentation/controllers/availability_controller.dart';
import 'package:hcs/features/Home/Customer/presentation/controllers/customer_controller.dart';
import 'package:hcs/features/Home/Driver_Payment/data/models/discount_type.dart';
import 'package:hcs/features/Home/Driver_Payment/data/models/drivers_model.dart';
import 'package:hcs/features/Home/Driver_Payment/data/repositories/driver_payment_repo.dart';
import 'package:hcs/features/Home/Driver_Payment/presentation/controllers/driver_payment_state.dart';
import 'package:hcs/features/Home/deep_clean/presentation/controller/deep_clean_controller.dart';
import 'package:hcs/features/Home/Employees/presentation/controllers/employees_controller.dart';
import 'package:hcs/src/enums/service_type.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'drivers_payment_controllers.g.dart';

/// Thrown when the customer balance is requested without a selected customer.
class MissingCustomerException implements Exception {
  const MissingCustomerException();
}

// Known behavior kept from the original `copyWith`: every state update that
// does not set `currentDriversPage` resets it to `null`, so those updates pass
// `currentDriversPage: null` explicitly.
@riverpod
class DriversPaymentController extends _$DriversPaymentController {
  static const int _firstPage = 1;
  static const int _secondPage = 2;
  static const double _noCost = 0.0;
  static const double _fullDayCleaningFee = 100.0;
  static const double _defaultCleaningFee = 50.0;
  static const double _minPercentage = 0.0;
  static const double _maxPercentage = 100.0;
  static const int _percentageFractionDigits = 2;

  /// Index of the "no discount" entry selected when the total is overridden.
  static const int _overrideDiscountIndex = 6;

  int _latestDriversRequest = 0;
  int _latestDiscountRequest = 0;
  int _latestBalanceRequest = 0;

  @override
  DriverPaymentState build() => const DriverPaymentState();

  void withCleaningSupplies(bool choice) {
    state = state.copyWith(
      withCleaningSupplies: choice,
      currentDriversPage: null,
    );
    final cleaningSupplies = calculatewithCleaningSupplies();
    state = state.copyWith(
      costAfterCleaningSuplies: cleaningSupplies,
      fees: cleaningSupplies,
      currentDriversPage: null,
    );
  }

  void selectPaymentMethod(PaymentMethod paymentMethod) {
    state = state.copyWith(
      selectedPaymentMethod: paymentMethod,
      currentDriversPage: null,
    );
  }

  void editFeesAmount(double? fees) {
    state = state.copyWith(fees: fees ?? state.fees, currentDriversPage: null);
  }

  /// Loads the discount types and recalculates the total with the current
  /// discount percentage (no discount is auto-selected).
  Future<void> getDiscountType() async {
    final requestId = ++_latestDiscountRequest;
    bool isOutdated() => !ref.mounted || requestId != _latestDiscountRequest;

    final repository = ref.read(driverPaymentRepositoryProvider);
    state = state.copyWith(
      discountType: const AsyncLoading(),
      currentDriversPage: null,
    );
    try {
      final discountTypes = await repository.getDiscountType();
      if (isOutdated()) return;

      calculateTotalCost(state.discountPercentage);
      state = state.copyWith(
        discountType: AsyncData(discountTypes.data),
        currentDriversPage: null,
      );
    } catch (error, stackTrace) {
      if (isOutdated()) return;
      state = state.copyWith(
        discountType: AsyncError(error, stackTrace),
        currentDriversPage: null,
      );
    }
  }

  Future<void> getCustomerBalance() async {
    final requestId = ++_latestBalanceRequest;
    bool isOutdated() => !ref.mounted || requestId != _latestBalanceRequest;

    final repository = ref.read(driverPaymentRepositoryProvider);
    final selectedCustomer = ref
        .read(customerControllerProvider)
        .selectedCustomer;
    state = state.copyWith(
      customerBalance: const AsyncLoading(),
      currentDriversPage: null,
    );
    if (selectedCustomer == null) {
      state = state.copyWith(
        customerBalance: AsyncError(
          const MissingCustomerException(),
          StackTrace.current,
        ),
        currentDriversPage: null,
      );
      return;
    }
    try {
      final customerBalance = await repository.getCustomerBalance(
        selectedCustomer.customerId,
      );
      if (isOutdated()) return;

      calculateTotalCost(state.discountPercentage);
      state = state.copyWith(
        customerBalance: AsyncData(customerBalance.data),
        currentDriversPage: null,
      );
    } catch (error, stackTrace) {
      if (isOutdated()) return;
      state = state.copyWith(
        customerBalance: AsyncError(error, stackTrace),
        currentDriversPage: null,
      );
    }
  }

  void idAdvancedToggle() {
    state = state.copyWith(
      isAdvancedBalance: !state.isAdvancedBalance,
      currentDriversPage: null,
    );
  }

  /// Selects a discount and recalculates the costs with its percentage.
  void selectDiscount(Discount? selectedDiscount) {
    calculateTotalCost(
      selectedDiscount?.discountPercentage.toDouble() ?? _minPercentage,
    );
    state = state.copyWith(
      selectedDiscount: selectedDiscount ?? state.selectedDiscount,
      currentDriversPage: null,
    );
  }

  void setNote(String note) {
    state = state.copyWith(note: note, currentDriversPage: null);
  }

  /// Cleaning supplies fee: none for Packages, 100 for Full Day, 50 otherwise.
  double calculatewithCleaningSupplies() {
    if (!state.withCleaningSupplies) return _noCost;

    final availability = ref.read(availabilityControllerProvider);
    if (availability.selectedServiceType == ServiceType.packages.apiValue) {
      return _noCost;
    }
    if (availability.selectedShiftType == ShiftType.fullDay.apiValue) {
      return _fullDayCleaningFee;
    }
    return _defaultCleaningFee;
  }

  /// Sum of the selected employees plus the employees assigned per date.
  double calculateEmployeesSum() {
    final selectedEmployees = ref
        .read(employeesControllerProvider)
        .selectedEmployees;
    final assignedEmployeesPerDate = ref
        .read(availabilityControllerProvider)
        .assignedEmployeesPerDate;

    var total = _noCost;
    for (final employee in selectedEmployees) {
      total += employee.serviceCost;
    }
    if (assignedEmployeesPerDate != null) {
      for (final employees in assignedEmployeesPerDate.values) {
        for (final employee in employees) {
          total += employee.serviceCost;
        }
      }
    }
    return total;
  }

  /// Replaces the total with [newTotal] and derives the discount percentage
  /// `(base - newTotal) / base * 100`, clamped to 0–100.
  void overrideTotalCost(double? newTotal, bool isHanded) {
    final discounted = newTotal ?? _noCost;
    final base = calculateEmployeesSum();

    var percentage = _minPercentage;
    if (base > 0 && !isHanded) {
      percentage = ((base - discounted) / base) * _maxPercentage;
      percentage = percentage.clamp(_minPercentage, _maxPercentage);
    }
    final roundedPercentage = double.parse(
      percentage.toStringAsFixed(_percentageFractionDigits),
    );
    calculateTotalCost(roundedPercentage);

    final discounts = state.discountType.value ?? const <Discount>[];
    state = state.copyWith(
      originalCost: newTotal ?? state.originalCost,
      newCost: newTotal ?? state.newCost,
      selectedDiscount:
          discounts.elementAtOrNull(_overrideDiscountIndex) ??
          state.selectedDiscount,
      discountedCost: newTotal != null ? discounted : state.discountedCost,
      discountPercentage: newTotal != null
          ? roundedPercentage
          : state.discountPercentage,
      currentDriversPage: null,
    );
  }

  /// Deep Clean / Maintenance subtotal: Σ rate × qty.
  double calculateServiceItemsSum() {
    final deepCleanState = ref.read(deepCleanControllerProvider);
    return deepCleanState.chosenServices.fold<double>(
      _noCost,
      (sum, item) =>
          sum + ((item.rate ?? _noCost) * deepCleanState.qtyFor(item.itemCode)),
    );
  }

  /// Updates `originalCost`, `discountedCost` and `discountPercentage`.
  /// The percentage is clamped to 0–100; `null` means 0.
  void calculateTotalCost(double? discountPercentage) {
    final percentage = (discountPercentage ?? _minPercentage).clamp(
      _minPercentage,
      _maxPercentage,
    );

    final selectedServiceType = ref
        .read(availabilityControllerProvider)
        .selectedServiceType;
    final usesServiceItems =
        selectedServiceType == ServiceType.deepClean.apiValue ||
        selectedServiceType == ServiceType.maintenance.apiValue;

    final employeesCost = calculateEmployeesSum();
    final cleaningSupplies = calculatewithCleaningSupplies();
    final totalCost = usesServiceItems
        ? calculateServiceItemsSum()
        : employeesCost;
    final discountAmount = totalCost * (percentage / _maxPercentage);

    state = state.copyWith(
      originalCost: totalCost,
      discountedCost: totalCost - discountAmount + cleaningSupplies,
      discountPercentage: percentage,
      currentDriversPage: null,
    );
  }

  void selectDriver(Driver? selectedDriver) {
    state = state.copyWith(
      selectedDriver: selectedDriver ?? state.selectedDriver,
      currentDriversPage: null,
    );
  }

  /// Loads the first page of drivers and preselects the first driver.
  Future<void> fetchDrivers() async {
    final requestId = ++_latestDriversRequest;
    bool isOutdated() => !ref.mounted || requestId != _latestDriversRequest;

    final repository = ref.read(driverPaymentRepositoryProvider);
    state = state.copyWith(
      drivers: const AsyncLoading(),
      currentDriversPage: null,
    );
    try {
      final driversResponse = await repository.getDrivers(page: _firstPage);
      if (isOutdated()) return;

      final hasSecondPage = driversResponse.pagination.totalPages > _firstPage;
      state = state.copyWith(
        currentDriversPage: hasSecondPage ? _secondPage : null,
        selectedDriver:
            driversResponse.data.firstOrNull ?? state.selectedDriver,
        drivers: AsyncData(driversResponse.data),
      );
    } catch (error, stackTrace) {
      if (isOutdated()) return;
      state = state.copyWith(
        drivers: AsyncError(error, stackTrace),
        currentDriversPage: null,
      );
    }
  }

  Future<void> onLoadMoreDrivers() async {
    final page = state.currentDriversPage;
    if (page == null) return;

    final requestId = ++_latestDriversRequest;
    bool isOutdated() => !ref.mounted || requestId != _latestDriversRequest;

    final repository = ref.read(driverPaymentRepositoryProvider);
    try {
      final driversResponse = await repository.getDrivers(page: page);
      if (isOutdated()) return;

      final pagination = driversResponse.pagination;
      final hasNextPage = pagination.totalPages > pagination.page;
      state = state.copyWith(
        currentDriversPage: hasNextPage ? pagination.page + 1 : null,
        drivers: AsyncData([...?state.drivers.value, ...driversResponse.data]),
      );
    } catch (error, stackTrace) {
      if (isOutdated()) return;
      state = state.copyWith(
        drivers: AsyncError(error, stackTrace),
        currentDriversPage: null,
      );
    }
  }
}
