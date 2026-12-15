import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hcs/features/Home/Driver_Payment/data/models/customer_balance_model.dart';
import 'package:hcs/features/Home/Driver_Payment/data/models/discount_type.dart';
import 'package:hcs/features/Home/Driver_Payment/data/models/drivers_model.dart';
import 'package:hcs/src/enums/service_type.dart';

part 'driver_payment_state.freezed.dart';

@freezed
abstract class DriverPaymentState with _$DriverPaymentState {
  const DriverPaymentState._();

  const factory DriverPaymentState({
    // Drivers
    @Default(AsyncLoading()) AsyncValue<List<Driver>> drivers,
    int? currentDriversPage,
    Driver? selectedDriver,

    // Discount & cost
    @Default(AsyncLoading()) AsyncValue<List<Discount>> discountType,
    Discount? selectedDiscount,
    double? discountPercentage,
    @Default(0.0) double originalCost,
    double? discountedCost,
    double? newCost,
    @Default(0.0) double? costAfterCleaningSuplies,
    @Default(false) bool withCleaningSupplies,
    double? fees,

    // Payment
    @Default(PaymentMethod.skipCash) PaymentMethod selectedPaymentMethod,
    @Default('') String note,
    @Default(AsyncLoading()) AsyncValue<CustomerBalanceData> customerBalance,
    @Default(false) bool isAdvancedBalance,
  }) = _DriverPaymentState;

  /// Total shown to the user: the discounted cost when it is positive,
  /// otherwise the original cost.
  double get displayedTotalCost {
    final discountedCost = this.discountedCost;
    if (discountedCost == null || discountedCost <= 0) return originalCost;
    return discountedCost;
  }

  /// The original cost is shown struck through when a different discounted
  /// cost exists.
  bool get showsOriginalCost =>
      discountedCost != null && discountedCost != originalCost;
}
