import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hcs/src/enums/orders_status_enums.dart';
import 'package:hcs/src/enums/shift_type_enum.dart';

part 'myorders_state.freezed.dart';

/// Status and shift filters chosen in the My Orders filter menu.
@freezed
abstract class OrdersFilterState with _$OrdersFilterState {
  const factory OrdersFilterState({
    OrderStatus? status,
    ShiftTypeEnum? shiftType,
  }) = _OrdersFilterState;
}
