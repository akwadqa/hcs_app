import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hcs/features/MyOrders/domain/models/services_order/services_order_model.dart';

part 'orders_list_state.freezed.dart';

/// State of one orders tab (today, tomorrow or a picked date).
@freezed
abstract class OrdersListState with _$OrdersListState {
  const factory OrdersListState({
    @Default(AsyncLoading()) AsyncValue<List<Order>> orders,
  }) = _OrdersListState;
}
