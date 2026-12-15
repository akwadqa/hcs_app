/// Shift filter used on the My Orders screen.
enum ShiftTypeEnum {
  fullDay(label: 'Full Day', apiValue: 'Full Day', labelKey: 'shiftFullDay'),
  morningShift(
    label: 'Morning Shift',
    apiValue: 'Morning Shift',
    labelKey: 'shiftMorning',
  ),
  eveningShift(
    label: 'Evening Shift',
    apiValue: 'Evening Shift',
    labelKey: 'shiftEvening',
  ),
  overTime(
    label: 'Over Time',
    apiValue: 'OverTime',
    labelKey: 'shiftOverTimeFilter',
  );

  const ShiftTypeEnum({
    required this.label,
    required this.apiValue,
    required this.labelKey,
  });

  final String label;

  /// Value sent to the API.
  final String apiValue;

  /// Translation key for display.
  final String labelKey;
}
