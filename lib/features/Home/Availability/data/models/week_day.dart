/// Week days for package visits.
///
/// [apiValue] is the lowercase English name stored in state and sent to the
/// API; [labelKey] is the translation key used to display it.
enum WeekDay {
  sunday('sunday', 'availabilitySunday'),
  monday('monday', 'availabilityMonday'),
  tuesday('tuesday', 'availabilityTuesday'),
  wednesday('wednesday', 'availabilityWednesday'),
  thursday('thursday', 'availabilityThursday'),
  friday('friday', 'availabilityFriday'),
  saturday('saturday', 'availabilitySaturday');

  const WeekDay(this.apiValue, this.labelKey);

  final String apiValue;
  final String labelKey;

  /// Maps [DateTime.weekday] (monday = 1 … sunday = 7). Unknown values fall
  /// back to [sunday].
  static WeekDay fromWeekday(int weekday) => switch (weekday) {
    DateTime.monday => monday,
    DateTime.tuesday => tuesday,
    DateTime.wednesday => wednesday,
    DateTime.thursday => thursday,
    DateTime.friday => friday,
    DateTime.saturday => saturday,
    _ => sunday,
  };

  /// Translation key for an [apiValue]; returns the value itself when it is
  /// not a known day.
  static String labelKeyFor(String apiValue) {
    for (final day in WeekDay.values) {
      if (day.apiValue == apiValue) return day.labelKey;
    }
    return apiValue;
  }
}
