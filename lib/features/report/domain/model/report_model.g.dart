// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'report_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OrdersReport _$OrdersReportFromJson(Map<String, dynamic> json) =>
    _OrdersReport(
      reports: (json['orders'] as List<dynamic>)
          .map((e) => ReportModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      total: Totals.fromJson(json['totals'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$OrdersReportToJson(_OrdersReport instance) =>
    <String, dynamic>{'orders': instance.reports, 'totals': instance.total};

_Totals _$TotalsFromJson(Map<String, dynamic> json) => _Totals(
  totalOutstandingAmount: (json['outstanding_amount'] as num).toInt(),
  totalNetAmount: (json['total_net_amount'] as num).toInt(),
  totalReceivedAmount: (json['received_amount'] as num).toInt(),
);

Map<String, dynamic> _$TotalsToJson(_Totals instance) => <String, dynamic>{
  'outstanding_amount': instance.totalOutstandingAmount,
  'total_net_amount': instance.totalNetAmount,
  'received_amount': instance.totalReceivedAmount,
};

_ReportModel _$ReportModelFromJson(Map<String, dynamic> json) => _ReportModel(
  serviceOrderId: json['service_order_id'] as String,
  status: json['status'] as String,
  postingDate: json['posting_date'] as String,
  serviceType: json['service_type'] as String,
  methodOfPayment: json['method_of_payment'] as String,
  totalNetAmount: (json['total_net_amount'] as num).toInt(),
);

Map<String, dynamic> _$ReportModelToJson(_ReportModel instance) =>
    <String, dynamic>{
      'service_order_id': instance.serviceOrderId,
      'status': instance.status,
      'posting_date': instance.postingDate,
      'service_type': instance.serviceType,
      'method_of_payment': instance.methodOfPayment,
      'total_net_amount': instance.totalNetAmount,
    };
