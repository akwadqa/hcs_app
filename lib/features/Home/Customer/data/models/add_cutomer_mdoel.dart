import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hcs/features/Home/Customer/data/models/customer_area.dart';
import 'package:hcs/features/Home/Customer/data/models/customer_type.dart';

part 'add_cutomer_mdoel.freezed.dart';

@freezed
abstract class AddCustomerParams with _$AddCustomerParams {
  const AddCustomerParams._();

  const factory AddCustomerParams({
    required CustomerType customerType,
    required String customerName,
    required String customerQid,
    required String customerPhone,
    required CustomerArea? customerArea,
    required String customerZone,
    required String customerLocation,
  }) = _AddCustomerParams;

  /// Form fields of `customer.customer`.
  Map<String, dynamic> toFormMap() => {
    'customer_type': customerType.apiValue,
    'customer_name': customerName,
    'customer_qid': customerQid,
    'customer_phone': customerPhone,
    'zone': customerZone,
    'location': customerArea?.apiValue,
    'location_url': customerLocation,
  };
}
