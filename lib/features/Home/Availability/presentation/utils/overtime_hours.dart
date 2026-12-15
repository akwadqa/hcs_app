import 'package:hcs/src/enums/service_type.dart';

/// Rules of the `overtime_hours` value of the Overtime service.
///
/// Morning and Evening allow 1 to 5 hours (default 5). Full Day defaults to
/// 10 and is only limited by the length of a day.
abstract class OvertimeHours {
  static const int min = 1;
  static const int _partialShiftMax = 5;
  static const int _partialShiftDefault = 5;
  static const int _fullDayMax = 24;
  static const int _fullDayDefault = 10;

  static bool _isFullDay(String shift) => shift == ShiftType.fullDay.apiValue;

  static int maxFor(String shift) =>
      _isFullDay(shift) ? _fullDayMax : _partialShiftMax;

  /// The [entered] hours, or the default of [shift] when nothing was typed.
  static String resolve({required String shift, required String? entered}) =>
      entered ?? '${_isFullDay(shift) ? _fullDayDefault : _partialShiftDefault}';

  static bool isValid({required String shift, required String? entered}) {
    final hours = num.tryParse(resolve(shift: shift, entered: entered));
    return hours != null && hours >= min && hours <= maxFor(shift);
  }
}
