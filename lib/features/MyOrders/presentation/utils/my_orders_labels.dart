import 'package:easy_localization/easy_localization.dart';
import 'package:hcs/features/MyOrders/presentation/utils/my_orders_strings.dart';
import 'package:hcs/src/enums/orders_status_enums.dart';
import 'package:hcs/src/enums/service_type.dart';
import 'package:hcs/src/enums/shift_type_enum.dart';

/// Translated display labels for backend values (status, shift, service
/// type, payment method). Unknown values are shown as received.
abstract class MyOrdersLabels {
  static const String _legacyOvertimeShift = 'overtime';

  /// Old orders stored Overtime as a shift ("OverTime" / "Over Time"). New
  /// ones use [ServiceType.overtime] with a real shift.
  static bool isLegacyOvertimeShift(String shift) =>
      shift.toLowerCase().replaceAll(' ', '') == _legacyOvertimeShift;

  /// Order status; "Pending for Outstanding Balance" is shortened to "POB".
  static String status(String status) {
    for (final orderStatus in OrderStatus.values) {
      if (orderStatus.label != status) continue;
      return orderStatus == OrderStatus.pendingOutstanding
          ? MyOrdersStrings.statusPob.tr()
          : orderStatus.labelKey.tr();
    }
    return status;
  }

  static String shift(String shift) {
    if (isLegacyOvertimeShift(shift)) return ServiceType.overtime.labelKey.tr();
    final shiftKey = ShiftType.labelKeyFor(shift);
    if (shiftKey != shift) return shiftKey.tr();
    for (final filterShift in ShiftTypeEnum.values) {
      if (filterShift.label == shift || filterShift.apiValue == shift) {
        return filterShift.labelKey.tr();
      }
    }
    return shift;
  }

  static String serviceType(String serviceType) {
    for (final type in ServiceType.values) {
      if (type.apiValue == serviceType) return type.labelKey.tr();
    }
    return serviceType;
  }

  static String paymentMethod(String method) {
    final methodKey = PaymentMethod.labelKeyFor(method);
    return methodKey == method ? method : methodKey.tr();
  }
}
