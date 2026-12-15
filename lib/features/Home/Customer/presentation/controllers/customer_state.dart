import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hcs/features/Home/Customer/data/models/customers_model.dart';

part 'customer_state.freezed.dart';

@freezed
abstract class CustomerState with _$CustomerState {
  const factory CustomerState({
    @Default(AsyncLoading()) AsyncValue<List<Customers>> customers,
    @Default(AsyncData(null)) AsyncValue<void> addCustomer,

    /// Next page to load, `null` when there is no more data.
    int? currentCustomersPage,
    Customers? selectedCustomer,
    @Default('') String customerSearchedFor,
  }) = _CustomerState;
}
