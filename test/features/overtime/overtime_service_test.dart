import 'package:flutter_test/flutter_test.dart';
import 'package:hcs/features/Home/Availability/presentation/controllers/service_config_state.dart';
import 'package:hcs/features/Home/Availability/presentation/utils/overtime_hours.dart';
import 'package:hcs/features/MyOrders/presentation/utils/my_orders_labels.dart';
import 'package:hcs/src/enums/service_type.dart';
import 'package:hcs/src/enums/shift_type_enum.dart';

void main() {
  test('Overtime is a service type and not a shift', () {
    expect(ServiceType.fromApiValue('Overtime'), ServiceType.overtime);
    final shifts = [
      ...ShiftType.values.map((s) => s.apiValue),
      ...ShiftTypeEnum.values.map((s) => s.apiValue),
    ];
    expect(shifts.where((s) => s.toLowerCase().contains('over')), isEmpty);
  });

  test('Overtime uses the single-date flow', () {
    final state = ServiceConfigState(
      selectedServiceType: ServiceType.overtime.apiValue,
    );
    expect(state.isOvertimeService, isTrue);
    expect(state.isDailyService, isTrue);
    expect(const ServiceConfigState().isOvertimeService, isFalse);
  });

  test('default hours depend on the shift', () {
    String hours(ShiftType shift) =>
        OvertimeHours.resolve(shift: shift.apiValue, entered: null);
    expect(hours(ShiftType.morning), '5');
    expect(hours(ShiftType.evening), '5');
    expect(hours(ShiftType.fullDay), '10');
  });

  test('hours are validated per shift', () {
    bool valid(ShiftType shift, String? hours) =>
        OvertimeHours.isValid(shift: shift.apiValue, entered: hours);
    expect(valid(ShiftType.morning, null), isTrue);
    expect(valid(ShiftType.morning, '1'), isTrue);
    expect(valid(ShiftType.evening, '5'), isTrue);
    expect(valid(ShiftType.evening, '6'), isFalse);
    expect(valid(ShiftType.morning, '0'), isFalse);
    expect(valid(ShiftType.morning, ''), isFalse);
    expect(valid(ShiftType.morning, 'abc'), isFalse);
    expect(valid(ShiftType.fullDay, '12'), isTrue);
    expect(valid(ShiftType.fullDay, '25'), isFalse);
  });

  test('legacy overtime shift values are recognized', () {
    expect(MyOrdersLabels.isLegacyOvertimeShift('OverTime'), isTrue);
    expect(MyOrdersLabels.isLegacyOvertimeShift('Over Time'), isTrue);
    expect(MyOrdersLabels.isLegacyOvertimeShift('Full Day'), isFalse);
  });
}
