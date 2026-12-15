import 'package:freezed_annotation/freezed_annotation.dart';

part 'report_model.freezed.dart';
part 'report_model.g.dart';

@freezed
abstract class OrdersReport with _$OrdersReport {
  const factory OrdersReport({
    @JsonKey(name: 'orders') required List<ReportModel> reports,
    @JsonKey(name: 'totals') required Totals total,
  }) = _OrdersReport;

  factory OrdersReport.fromJson(Map<String, dynamic> json) =>
      _$OrdersReportFromJson(json);
}

@freezed
abstract class Totals with _$Totals {
  const factory Totals({
    @JsonKey(name: 'outstanding_amount') required int totalOutstandingAmount,
    @JsonKey(name: 'total_net_amount') required int totalNetAmount,
    @JsonKey(name: 'received_amount') required int totalReceivedAmount,
  }) = _Totals;

  factory Totals.fromJson(Map<String, dynamic> json) => _$TotalsFromJson(json);
}

@freezed
abstract class ReportModel with _$ReportModel {
  const factory ReportModel({
    @JsonKey(name: 'service_order_id') required String serviceOrderId,
    @JsonKey(name: 'status') required String status,
    @JsonKey(name: 'posting_date') required String postingDate,
    @JsonKey(name: 'service_type') required String serviceType,
    @JsonKey(name: 'method_of_payment') required String methodOfPayment,
    @JsonKey(name: 'total_net_amount') required int totalNetAmount,
  }) = _ReportModel;

  factory ReportModel.fromJson(Map<String, dynamic> json) =>
      _$ReportModelFromJson(json);
}
