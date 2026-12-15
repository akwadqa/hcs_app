import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hcs/features/MyOrders/domain/models/order_details/order_details_model.dart';

part 'order_details_state.freezed.dart';

@freezed
abstract class OrderDetailsState with _$OrderDetailsState {
  const factory OrderDetailsState({
    @Default(AsyncLoading()) AsyncValue<OrderDetails> details,
  }) = _OrderDetailsState;
}
