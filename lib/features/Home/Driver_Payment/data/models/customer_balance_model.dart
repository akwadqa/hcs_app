import 'package:freezed_annotation/freezed_annotation.dart';

part 'customer_balance_model.freezed.dart';
part 'customer_balance_model.g.dart';

@freezed
abstract class CustomerBalanceModel with _$CustomerBalanceModel {
  const factory CustomerBalanceModel({
    @JsonKey(name: 'status_code') required int statusCode,
    @JsonKey(name: 'error') required int error,
    @JsonKey(name: 'message') required String message,
    @JsonKey(name: 'data') required CustomerBalanceData data,
  }) = _CustomerBalanceModel;

  factory CustomerBalanceModel.fromJson(Map<String, dynamic> json) =>
      _$CustomerBalanceModelFromJson(json);
}

@freezed
abstract class CustomerBalanceData with _$CustomerBalanceData {
  const factory CustomerBalanceData({
    @JsonKey(name: 'outstanding_balance') required double outstandingBalance,
    @JsonKey(name: 'advance_balance') required double advanceBalance,
  }) = _CustomerBalanceData;

  factory CustomerBalanceData.fromJson(Map<String, dynamic> json) =>
      _$CustomerBalanceDataFromJson(json);
}
