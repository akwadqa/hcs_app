import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hcs/features/Home/Employees/data/models/employees_model.dart';

part 'order_summary.freezed.dart';

/// One Packages visit shown on the order summary (local only).
@freezed
abstract class VisitSummary with _$VisitSummary {
  const factory VisitSummary({
    required int visitNumber,
    required DateTime date,
    required String shiftType,
    required String serviceCategory,
    required List<Employee> employees,
  }) = _VisitSummary;
}

/// Packages order summary built by `AvailabilityController.buildOrderSummary`.
@freezed
abstract class OrderSummary with _$OrderSummary {
  const factory OrderSummary({
    required String serviceCategory,
    required String serviceType,
    required String shiftType,
    required List<VisitSummary> visits,
  }) = _OrderSummary;
}
