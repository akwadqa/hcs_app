import 'package:dio/dio.dart';
import 'package:hcs/features/Home/Employees/data/models/employees_model.dart';
import 'package:intl/intl.dart';

class ServiceItemParam {
  final String itemCode;
  final double? priceListRate;
  final int qty;
  final double rate;

  ServiceItemParam({
    required this.itemCode,
    required this.rate,
    this.priceListRate,
    this.qty = 1,
  });

  Map<String, dynamic> toMap() => {
    'item_code': itemCode,
    if (priceListRate != null) 'price_list_rate': priceListRate,
    'qty': qty,
    'rate': rate,
  };
}

class SubmitServiceParams {
  final String customerId;
  final String customerName;
  final String driver;
  final bool isPartTime;
  final String date;
  final String shift;
  final String serviceType;
  final String shiftType;
  final List<String>? days;
  final List<Employee> employees;
  final String paymentMethod;
  final String note;
  final String? discountType;
  final String? flexibleOption;
  final String? overTimeHours;
  final String discountPercentage;
  final String totalAmount;
  final double? totalNetAmount;
  final double? discountCost;
  final double? cleaningSuppliesFees;
  final bool withCleaningSupplies;
  final bool useAdvancedPayment;
  final bool? outstandingBalance;
  final Map<String, List<Employee>>? assignedEmployeesPerDate;

  /// Chosen Deep Clean / Maintenance services. When not empty they are sent
  /// as `service_items` and `employees` is sent empty.
  final List<ServiceItemParam>? serviceItems;

  SubmitServiceParams({
    required this.customerId,
    required this.customerName,
    required this.driver,
    required this.date,
    required this.shift,
    required this.serviceType,
    required this.isPartTime,
    required this.shiftType,
    required this.days,
    required this.employees,
    required this.paymentMethod,
    required this.note,
    required this.totalAmount,
    required this.totalNetAmount,
    required this.discountCost,
    required this.discountType,
    required this.discountPercentage,
    required this.cleaningSuppliesFees,
    required this.withCleaningSupplies,
    required this.useAdvancedPayment,
    this.assignedEmployeesPerDate,
    this.flexibleOption,
    this.overTimeHours,
    this.outstandingBalance,
    this.serviceItems,
  });

  static const String _dayNamePattern = 'EEEE';

  /// Weekday name (Monday, Tuesday, ...) of a `yyyy-MM-dd` date.
  static String _dayName(String date) =>
      DateFormat(_dayNamePattern).format(DateTime.parse(date));

  static int _flag(bool value) => value ? 1 : 0;

  Map<String, dynamic> toMap() {
    final baseAmount = double.tryParse(totalAmount) ?? 0.0;
    final serviceItems = this.serviceItems;
    final hasServiceItems = serviceItems != null && serviceItems.isNotEmpty;
    final assignedEmployeesPerDate = this.assignedEmployeesPerDate;

    List<Map<String, dynamic>> mapEmployees() {
      if (hasServiceItems) return const [];
      if (assignedEmployeesPerDate != null) {
        return [
          for (final entry in assignedEmployeesPerDate.entries)
            for (final employee in entry.value)
              {
                'employee_name': employee.name,
                'occupation': employee.designation,
                'shift': employee.shift,
                'base_amount': baseAmount,
                'monthly_contract_amount': employee.serviceCost,
                'date': entry.key,
                'day': _dayName(entry.key),
              },
        ];
      }
      return employees
          .map(
            (employee) => {
              'employee_name': employee.name,
              'occupation': employee.designation,
              'monthly_contract_amount': employee.serviceCost,
              'shift': shiftType,
              'date': date,
              'day': _dayName(date),
            },
          )
          .toList();
    }

    return {
      'is_part_time': _flag(isPartTime),
      'customer': customerId,
      'driver': driver,
      'date': date,
      'with_cleaning_supplies': _flag(withCleaningSupplies),
      'service_type': serviceType,
      if (overTimeHours != null) 'overtime_hours': overTimeHours,
      if (flexibleOption != null) 'flexible_option': '$flexibleOption visits',
      'shift_type': shiftType,
      'employees': mapEmployees(),
      if (hasServiceItems)
        'service_items': serviceItems
            .map((item) => item.toMap())
            .toList(growable: false),
      'payment_method': paymentMethod,
      'use_advance_payment': _flag(useAdvancedPayment),
      'note': note,
      if (discountType != null) 'discount_type': discountType,
      'discount_percentage': discountPercentage,
      // Known behavior kept as is: any non-null value (true or false) sends 1.
      'outstanding_balance':
          outstandingBalance == true || outstandingBalance != null ? 1 : 0,
      'cleaning_fee': cleaningSuppliesFees,
    };
  }

  FormData toFormData() => FormData.fromMap(toMap());
}
