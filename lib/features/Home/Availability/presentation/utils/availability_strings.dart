/// Translation keys used only by the Availability feature.
/// Week day labels are [WeekDay.labelKey].
abstract class AvailabilityStrings {
  static const String overtimeHours = 'availabilityOvertimeHours';
  static const String overtimeHoursRange = 'availabilityOvertimeHoursRange';

  // named args of [overtimeHoursRange]
  static const String minArg = 'min';
  static const String maxArg = 'max';

  static const String selectDate = 'availabilitySelectDate';
  static const String pleaseSelectDate = 'availabilityPleaseSelectDate';
  static const String isPartTime = 'availabilityIsPartTime';
}
