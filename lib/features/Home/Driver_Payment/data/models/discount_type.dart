import 'package:freezed_annotation/freezed_annotation.dart';

part 'discount_type.freezed.dart';
part 'discount_type.g.dart';

@freezed
abstract class DiscountTypes with _$DiscountTypes {
  const factory DiscountTypes({
    @JsonKey(name: 'status_code') required int statusCode,
    @JsonKey(name: 'error') required int error,
    @JsonKey(name: 'message') required String message,
    @JsonKey(name: 'data') required List<Discount> data,
  }) = _DiscountTypes;

  factory DiscountTypes.fromJson(Map<String, dynamic> json) =>
      _$DiscountTypesFromJson(json);
}

@freezed
abstract class Discount with _$Discount {
  const factory Discount({
    @JsonKey(name: 'id') required String id,
    @JsonKey(name: 'title') required String title,
    @JsonKey(name: 'discount_percentage') required int discountPercentage,
  }) = _Discount;

  factory Discount.fromJson(Map<String, dynamic> json) =>
      _$DiscountFromJson(json);
}
