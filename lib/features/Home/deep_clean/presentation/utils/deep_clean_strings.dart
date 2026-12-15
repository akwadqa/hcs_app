import 'package:hcs/src/enums/service_type.dart';

/// Translation keys used only by the Deep Clean / Maintenance screens.
abstract class DeepCleanStrings {
  static const String shiftMorning = 'deepCleanShiftMorning';
  static const String shiftEvening = 'deepCleanShiftEvening';
  static const String selectDate = 'deepCleanSelectDate';
  static const String serviceDetails = 'deepCleanServiceDetails';
  static const String addServices = 'deepCleanAddServices';
  static const String addAnotherService = 'deepCleanAddAnotherService';
  static const String numberOfDevices = 'deepCleanNumberOfDevices';
  static const String quantityHint = 'deepCleanQuantityHint';
  static const String searchService = 'deepCleanSearchService';
  static const String noResults = 'deepCleanNoResults';
  static const String orderSummary = 'deepCleanOrderSummary';
  static const String selectedServices = 'deepCleanSelectedServices';
  static const String back = 'deepCleanBack';
  static const String createOrder = 'deepCleanCreateOrder';
  static const String amountQar = 'deepCleanAmountQar';
  static const String totalServices = 'deepCleanTotalServices';
  static const String subtotal = 'deepCleanSubtotal';
}

extension DeepCleanModeLabel on HomeServiceMode {
  /// Translation key of the mode's service name.
  String get labelKey => switch (this) {
    HomeServiceMode.deepClean => ServiceType.deepClean.labelKey,
    HomeServiceMode.maintenance => ServiceType.maintenance.labelKey,
  };
}
