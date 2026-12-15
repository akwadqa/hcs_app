// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'services_order_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ServicesOrder _$ServicesOrderFromJson(Map<String, dynamic> json) =>
    _ServicesOrder(
      orders: (json['orders'] as List<dynamic>?)
          ?.map((e) => Order.fromJson(e as Map<String, dynamic>))
          .toList(),
      totals: json['totals'] == null
          ? null
          : Totals.fromJson(json['totals'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ServicesOrderToJson(_ServicesOrder instance) =>
    <String, dynamic>{'orders': instance.orders, 'totals': instance.totals};

_Order _$OrderFromJson(Map<String, dynamic> json) => _Order(
  serviceOrderId: json['service_order_id'] as String?,
  status: json['status'] as String?,
  postingDate: json['posting_date'] as String?,
  serviceType: json['service_type'] as String?,
  methodOfPayment: json['method_of_payment'] as String?,
  totalNetAmount: (json['total_net_amount'] as num?)?.toInt(),
  outstandingAmount: (json['outstanding_amount'] as num?)?.toInt(),
  receivedAmount: (json['received_amount'] as num?)?.toInt(),
  supervisorName: json['supervisor_name'] as String?,
  customerName: json['customer_name'] as String?,
  customerPhone: json['customer_phone'] as String?,
  numberOfCleaners: (json['number_of_cleaners'] as num?)?.toInt(),
  cleaners:
      (json['cleaners'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  totalNumberOfVisits: json['total_number_of_visits'] as String?,
  visitNumber: json['visit_number'] as String?,
  serviceShift: json['service_shift'] as String?,
  location: json['location'] as String?,
  locationUrl: json['location_url'] as String?,
);

Map<String, dynamic> _$OrderToJson(_Order instance) => <String, dynamic>{
  'service_order_id': instance.serviceOrderId,
  'status': instance.status,
  'posting_date': instance.postingDate,
  'service_type': instance.serviceType,
  'method_of_payment': instance.methodOfPayment,
  'total_net_amount': instance.totalNetAmount,
  'outstanding_amount': instance.outstandingAmount,
  'received_amount': instance.receivedAmount,
  'supervisor_name': instance.supervisorName,
  'customer_name': instance.customerName,
  'customer_phone': instance.customerPhone,
  'number_of_cleaners': instance.numberOfCleaners,
  'cleaners': instance.cleaners,
  'total_number_of_visits': instance.totalNumberOfVisits,
  'visit_number': instance.visitNumber,
  'service_shift': instance.serviceShift,
  'location': instance.location,
  'location_url': instance.locationUrl,
};

_Totals _$TotalsFromJson(Map<String, dynamic> json) => _Totals(
  totalOutstandingAmount: (json['total_outstanding_amount'] as num?)?.toInt(),
  totalNetAmount: (json['total_net_amount'] as num?)?.toInt(),
  totalReceivedAmount: (json['total_received_amount'] as num?)?.toInt(),
);

Map<String, dynamic> _$TotalsToJson(_Totals instance) => <String, dynamic>{
  'total_outstanding_amount': instance.totalOutstandingAmount,
  'total_net_amount': instance.totalNetAmount,
  'total_received_amount': instance.totalReceivedAmount,
};
