/// `date_type` query value of `/my_services_orders`.
///
/// [custom] is sent as an empty value together with `for_date`.
enum OrdersDateType {
  today('today'),
  tomorrow('tomorrow'),
  custom('');

  const OrdersDateType(this.apiValue);

  final String apiValue;
}
