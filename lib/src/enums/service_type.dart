/// Service types offered on the home screen (plus the bottom-nav sections).
///
/// [apiValue] is the value stored in state and sent to the backend.
/// [labelKey] is the translation key used to display it.
enum ServiceType {
  onCall('On Call', 'serviceOnCall'),
  packages('Packages', 'servicePackages'),
  deepClean('Deep Clean', 'serviceDeepClean'),
  maintenance('Maintenance', 'serviceMaintenance'),
  home('High Class Services', 'serviceHome'),
  myOrders('My Orders', 'myOrders'),
  settings('Settings', 'settings');

  const ServiceType(this.apiValue, this.labelKey);

  final String apiValue;
  final String labelKey;

  /// Unknown values fall back to [ServiceType.home].
  static ServiceType fromApiValue(String value) => ServiceType.values
      .firstWhere((type) => type.apiValue == value, orElse: () => home);
}

String serviceTypeToString(ServiceType serviceType) => serviceType.apiValue;

ServiceType stringToServiceType(String string) =>
    ServiceType.fromApiValue(string);

/// Shift values sent to the backend.
enum ShiftType {
  morning('Morning Shift', 'shiftMorning'),
  evening('Evening Shift', 'shiftEvening'),
  fullDay('Full Day', 'shiftFullDay'),
  overTime('OverTime', 'shiftOverTime'),
  partTime('Part Time', 'shiftPartTime');

  const ShiftType(this.apiValue, this.labelKey);

  final String apiValue;
  final String labelKey;

  /// Translation key for a shift [apiValue]; returns the value itself when it
  /// is not a known shift.
  static String labelKeyFor(String apiValue) {
    for (final shift in ShiftType.values) {
      if (shift.apiValue == apiValue) return shift.labelKey;
    }
    return apiValue;
  }
}

String shiftTypeToString(ShiftType shiftType) => shiftType.apiValue;

ShiftType stringToShiftType(String string) {
  switch (string) {
    case 'Morning':
      return ShiftType.morning;
    case 'Evening':
      return ShiftType.evening;
    case 'Full Day':
      return ShiftType.fullDay;
    case 'Part Time':
      return ShiftType.partTime;
    case 'Overtime' || 'Over time' || 'Over Time':
      return ShiftType.overTime;
    default:
      return ShiftType.fullDay;
  }
}

/// Employee service categories sent to the backend.
enum ServiceCategory {
  onCall('on Call', 'categoryOnCall'),
  stayIn('Stay - In', 'categoryStayIn'),
  company('Company', 'categoryCompany'),
  flexible('Flexible', 'categoryFlexible');

  const ServiceCategory(this.apiValue, this.labelKey);

  final String apiValue;
  final String labelKey;

  /// Translation key for a category [apiValue]; returns the value itself when
  /// it is not a known category.
  static String labelKeyFor(String apiValue) {
    for (final category in ServiceCategory.values) {
      if (category.apiValue == apiValue) return category.labelKey;
    }
    return apiValue;
  }
}

String serviceCategoryToString(ServiceCategory serviceCategory) =>
    serviceCategory.apiValue;

/// Payment methods sent to the backend.
enum PaymentMethod {
  skipCash('SkipCash', 'paymentSkipCash'),
  cash('Cash', 'paymentCash');

  const PaymentMethod(this.apiValue, this.labelKey);

  final String apiValue;
  final String labelKey;

  /// Translation key for a payment [apiValue]; returns the value itself when
  /// it is not a known method.
  static String labelKeyFor(String apiValue) {
    for (final method in PaymentMethod.values) {
      if (method.apiValue == apiValue) return method.labelKey;
    }
    return apiValue;
  }
}

String paymentMethodToString(PaymentMethod paymentMethod) =>
    paymentMethod.apiValue;

/// A "service items" flow (Deep Clean or Maintenance).
enum HomeServiceMode {
  deepClean(
    title: 'Deep Clean',
    apiServiceType: 'Deep Clean',
    orderServiceType: 'Deep Clean',
    showQtyField: false,
  ),
  maintenance(
    title: 'Maintenance',
    apiServiceType: 'Maintenance',
    orderServiceType: 'Maintenance',
    showQtyField: true,
  );

  const HomeServiceMode({
    required this.title,
    required this.apiServiceType,
    required this.orderServiceType,
    required this.showQtyField,
  });

  final String title;

  /// `service_type` query of `/service_items`.
  final String apiServiceType;

  /// `service_type` in the `create_service_order` body.
  final String orderServiceType;

  /// Maintenance asks for a quantity (number of devices).
  final bool showQtyField;

  static HomeServiceMode fromSelectedServiceType(String? selected) {
    if (selected == ServiceType.maintenance.apiValue) {
      return HomeServiceMode.maintenance;
    }
    return HomeServiceMode.deepClean;
  }

  static HomeServiceMode fromServiceType(ServiceType s) =>
      s == ServiceType.maintenance
      ? HomeServiceMode.maintenance
      : HomeServiceMode.deepClean;
}
