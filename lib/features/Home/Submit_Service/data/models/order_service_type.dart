/// `service_type` values of the `create_service_order` body for the employee
/// flows (Deep Clean / Maintenance use `HomeServiceMode.orderServiceType`).
enum OrderServiceType {
  /// On Call.
  daily('Daily'),

  overtime('Overtime'),

  /// Packages.
  flexible('Flexible');

  const OrderServiceType(this.apiValue);

  final String apiValue;
}
