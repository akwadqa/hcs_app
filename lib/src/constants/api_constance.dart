import 'package:hcs/src/constants/services_urls.dart';

/// Every backend URL. Built from `BASE_URL` (loaded from `.env` at startup)
/// and the Frappe app module `highclass.api.*`.
abstract class ApiConstance {
  static const String baseDomain = 'highclass';
  static const String baseImageUrl = 'https://$baseDomain.akwad.qa/';

  static const int customersPageSize = 100;
  static const int employeesPageSize = 10;
  static const int driversPageSize = 25;
  static const int appointmentsPageSize = 10;

  static String get baseUrl => ServicesUrls.baseUrl;
  static String get _api => '$baseUrl/$baseDomain.api';

  // Auth
  static String get loginPath => '$_api.authentication.login';
  static String forgotPassword(String email) =>
      '$baseUrl/frappe.core.doctype.user.user.reset_password?user=$email';
  static String get getVersion => '$_api.api.app_version';

  // Customers
  static String getCustomerBalance({required String customerId}) =>
      '$_api.customer.get_customer_balances?customer=$customerId';
  static String getCustomers({
    required String page,
    required String customerName,
  }) =>
      '$_api.customer.customers?page=$page&limit=$customersPageSize&search=$customerName';
  static String get addCustomers => '$_api.customer.customer';

  // Availability
  static String get getPackages => '$_api.service_type.service_types';

  // Report
  static String get getReport => '$_api.service_order.service_orders';

  // Employees
  static String getEmployees({
    required String serviceType,
    required String date,
    required List<String> days,
    required String shift,
    String? serviceCategory,
    String? employeeName,
    String? overTimeHours,
    required String page,
  }) {
    final queryParams = <String, String>{
      'service_type': serviceType,
      'date': date,
      'shift': shift,
      'overtime_hours': ?overTimeHours,
      'page': page,
      'limit': '$employeesPageSize',
    };
    if (serviceCategory != null &&
        serviceCategory.isNotEmpty &&
        overTimeHours == null) {
      queryParams['service_category'] = serviceCategory;
    }
    if (days.isNotEmpty) {
      queryParams['days'] = '$days';
    }
    if (employeeName != null && employeeName.isNotEmpty) {
      queryParams['employee_name'] = employeeName;
    }
    return Uri.parse(
      '$_api.employee.employees',
    ).replace(queryParameters: queryParams).toString();
  }

  // Drivers & discounts
  static String getDrivers(String page) =>
      '$_api.driver.drivers?page=$page&limit=$driversPageSize';
  static String getDiscoutType() => '$_api.discount_type.discount_types';

  // Submit service
  static String submitService() => '$_api.service_order.create_service_order';

  // My orders
  static String myServicesOrders() => '$_api.service_order.service_orders';
  static String getServiceOrderDetails() =>
      '$_api.service_order.service_order_details';
  static String appontmentsLogs() =>
      '$_api.staff_appointment_log.staff_appointment_logs?limit=$appointmentsPageSize';
  static String orderCancelltion() => '$_api.service_order.cancel_service_order';

  // Deep clean & maintenance
  static String getServiceItems({required String serviceType}) =>
      '$_api.service_type.service_items?service_type=$serviceType';
  static String getDeepCleanServices() => '$_api.service_type.service_items';
  static String createDeepCleanOrder() => '$_api.deep_clean.create_order';
}
