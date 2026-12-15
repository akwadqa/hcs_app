import 'package:freezed_annotation/freezed_annotation.dart';

part 'customers_model.freezed.dart';
part 'customers_model.g.dart';

@freezed
abstract class Customers with _$Customers {
  const factory Customers({
    @JsonKey(name: 'customer_id') required String customerId,
    @JsonKey(name: 'customer_name') required String customerName,
  }) = _Customers;

  factory Customers.fromJson(Map<String, dynamic> json) =>
      _$CustomersFromJson(json);
}
