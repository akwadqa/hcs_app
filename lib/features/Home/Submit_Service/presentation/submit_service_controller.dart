import 'package:hcs/features/Home/Availability/presentation/controllers/availability_controller.dart';
import 'package:hcs/features/Home/Availability/presentation/utils/overtime_hours.dart';
import 'package:hcs/features/Home/Customer/presentation/controllers/customer_controller.dart';
import 'package:hcs/features/Home/Driver_Payment/presentation/controllers/drivers_payment_controllers.dart';
import 'package:hcs/features/Home/Employees/presentation/controllers/employees_controller.dart';
import 'package:hcs/features/Home/Submit_Service/data/models/order_service_type.dart';
import 'package:hcs/features/Home/Submit_Service/data/models/submit_service_params.dart';
import 'package:hcs/features/Home/Submit_Service/data/repo/submit_servcie_repo.dart';
import 'package:hcs/features/Home/Submit_Service/presentation/submit_service_failure.dart';
import 'package:hcs/features/Home/Submit_Service/presentation/submit_service_state.dart';
import 'package:hcs/features/Home/deep_clean/presentation/controller/deep_clean_controller.dart';
import 'package:hcs/src/enums/service_type.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'submit_service_controller.g.dart';

@riverpod
class SubmitServiceController extends _$SubmitServiceController {
  static const int _yearDigits = 4;
  static const int _monthDayDigits = 2;

  @override
  SubmitServiceState build() => const SubmitServiceState();

  /// Builds the order from the flow providers and submits it. On success the
  /// flow providers are reset. The result is exposed through `state.submit`.
  Future<bool> submitService() async {
    final repository = ref.read(submitServiceRepositoryProvider);
    state = state.copyWith(submit: const AsyncLoading());

    final SubmitServiceParams params;
    try {
      params = _buildParams();
    } catch (error, stackTrace) {
      state = state.copyWith(submit: AsyncError(error, stackTrace));
      return false;
    }

    try {
      final succeeded = await repository.submitService(params);
      if (!ref.mounted) return false;

      if (!succeeded) {
        state = state.copyWith(
          submit: AsyncError(
            SubmitServiceFailure.serverError,
            StackTrace.current,
          ),
        );
        return false;
      }

      state = state.copyWith(submit: const AsyncData(null));
      ref.invalidate(employeesControllerProvider);
      ref.invalidate(customerControllerProvider);
      ref.invalidate(availabilityControllerProvider);
      ref.invalidate(driversPaymentControllerProvider);
      ref.invalidate(deepCleanControllerProvider);
      return true;
    } catch (error, stackTrace) {
      if (!ref.mounted) return false;
      state = state.copyWith(submit: AsyncError(error, stackTrace));
      return false;
    }
  }

  SubmitServiceParams _buildParams() {
    final availability = ref.read(availabilityControllerProvider);
    final availabilityNotifier = ref.read(
      availabilityControllerProvider.notifier,
    );
    final customer = ref.read(customerControllerProvider).selectedCustomer;
    final employeesState = ref.read(employeesControllerProvider);
    final payment = ref.read(driversPaymentControllerProvider);
    final deepCleanState = ref.read(deepCleanControllerProvider);

    if (customer == null) throw SubmitServiceFailure.missingCustomer;
    final driver = payment.selectedDriver;
    if (driver == null) throw SubmitServiceFailure.missingDriver;

    final selectedServiceType = availability.selectedServiceType;
    final isDailyService =
        availability.selectedPackage?.id == OrderServiceType.daily.apiValue ||
        selectedServiceType != ServiceType.packages.apiValue;
    final isOvertime = availability.isOvertimeService;
    if (isOvertime &&
        !OvertimeHours.isValid(
          shift: availability.selectedShiftType,
          entered: employeesState.overtimeHours,
        )) {
      throw SubmitServiceFailure.invalidOvertimeHours;
    }
    final isServiceItemsFlow = deepCleanState.chosenServices.isNotEmpty;
    final mode = HomeServiceMode.fromSelectedServiceType(selectedServiceType);

    final serviceItems = isServiceItemsFlow
        ? deepCleanState.chosenServices
              .map(
                (service) => ServiceItemParam(
                  itemCode: service.itemCode,
                  rate: service.rate ?? 0,
                  priceListRate: service.rate,
                  qty: deepCleanState.qtyFor(service.itemCode),
                ),
              )
              .toList()
        : null;

    final String serviceType;
    if (isServiceItemsFlow) {
      serviceType = mode.orderServiceType;
    } else if (isOvertime) {
      serviceType = OrderServiceType.overtime.apiValue;
    } else if (isDailyService) {
      serviceType = OrderServiceType.daily.apiValue;
    } else {
      serviceType = OrderServiceType.flexible.apiValue;
    }

    return SubmitServiceParams(
      shift: availability.selectedShiftType,
      isPartTime: availability.isPartTime,
      customerId: customer.customerId,
      customerName: customer.customerName,
      driver: driver.driverId,
      date: isServiceItemsFlow
          ? _formatApiDate(deepCleanState.selectedDate ?? DateTime.now())
          : availability.selectedDate,
      shiftType: isServiceItemsFlow
          ? deepCleanState.selectedShift?.shiftType.apiValue ??
                ShiftType.fullDay.apiValue
          : availability.selectedShiftType,
      days: availability.selectedDays,
      employees: isServiceItemsFlow
          ? const []
          : employeesState.selectedEmployees,
      assignedEmployeesPerDate: isServiceItemsFlow || isDailyService
          ? null
          : availability.assignedEmployeesPerDate,
      serviceType: serviceType,
      paymentMethod: payment.selectedPaymentMethod.apiValue,
      totalAmount: payment.originalCost.toString(),
      totalNetAmount: payment.newCost,
      discountCost: payment.discountedCost,
      discountType: payment.selectedDiscount?.id,
      cleaningSuppliesFees: payment.fees ?? payment.costAfterCleaningSuplies,
      discountPercentage: payment.discountPercentage.toString(),
      withCleaningSupplies: payment.withCleaningSupplies,
      note: payment.note,
      useAdvancedPayment: payment.isAdvancedBalance,
      flexibleOption: isDailyService || isServiceItemsFlow
          ? null
          : availabilityNotifier.requiredVisits.toString(),
      overTimeHours: isOvertime
          ? OvertimeHours.resolve(
              shift: availability.selectedShiftType,
              entered: employeesState.overtimeHours,
            )
          : null,
      outstandingBalance: payment.isAdvancedBalance,
      serviceItems: serviceItems,
    );
  }

  /// `yyyy-MM-dd` with Western digits whatever the locale.
  String _formatApiDate(DateTime date) =>
      '${date.year.toString().padLeft(_yearDigits, '0')}-'
      '${date.month.toString().padLeft(_monthDayDigits, '0')}-'
      '${date.day.toString().padLeft(_monthDayDigits, '0')}';
}
