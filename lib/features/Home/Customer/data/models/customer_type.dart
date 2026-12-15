/// Customer types accepted by `customer.customer`.
///
/// [apiValue] is sent to the backend, [labelKey] is the translation key.
enum CustomerType {
  company('Company', 'customerTypeCompany'),
  individual('Individual', 'customerTypeIndividual'),
  onCall('On Call', 'customerTypeOnCall');

  const CustomerType(this.apiValue, this.labelKey);

  final String apiValue;
  final String labelKey;
}
