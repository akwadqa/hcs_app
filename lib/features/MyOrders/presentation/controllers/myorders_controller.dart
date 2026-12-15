import 'package:hcs/features/MyOrders/presentation/controllers/custom_date_orders_controller.dart';
import 'package:hcs/features/MyOrders/presentation/controllers/today_orders_controller.dart';
import 'package:hcs/features/MyOrders/presentation/controllers/tomorrow_orders_controller.dart';
import 'package:hcs/features/MyOrders/presentation/utils/my_orders_tabs.dart';
import 'package:hcs/src/enums/orders_status_enums.dart';
import 'package:hcs/src/enums/shift_type_enum.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'myorders_state.dart';

part 'myorders_controller.g.dart';

/// Holds the order filters and dispatches search / filters to the orders
/// controller of the visible tab.
@Riverpod(keepAlive: true)
class MyOrdersController extends _$MyOrdersController {
  @override
  OrdersFilterState build() => const OrdersFilterState();

  void searchOrder({required String searchedOrder, required int tabIndex}) {
    switch (tabIndex) {
      case MyOrdersTabs.customDate:
        ref
            .read(customDateOrdersControllerProvider.notifier)
            .applySearch(searchedOrder);
      case MyOrdersTabs.tomorrow:
        ref
            .read(tomorrowOrdersControllerProvider.notifier)
            .applySearch(searchedOrder);
      default:
        ref
            .read(todayOrdersControllerProvider.notifier)
            .applySearch(searchedOrder);
    }
  }

  /// A `null` status keeps the current one.
  void updateStatus(OrderStatus? status) {
    if (status == null) return;
    state = state.copyWith(status: status);
  }

  /// A `null` shift keeps the current one.
  void updateShiftType(ShiftTypeEnum? shiftType) {
    if (shiftType == null) return;
    state = state.copyWith(shiftType: shiftType);
  }

  void clearFilters() => state = const OrdersFilterState();

  void applyFilters({required int tabIndex}) {
    final status = state.status?.apiValue ?? '';
    final shiftType = state.shiftType?.apiValue;

    switch (tabIndex) {
      case MyOrdersTabs.customDate:
        ref
            .read(customDateOrdersControllerProvider.notifier)
            .applyFilters(status: status, shiftType: shiftType);
      case MyOrdersTabs.today:
        ref
            .read(todayOrdersControllerProvider.notifier)
            .applyFilters(status: status, shiftType: shiftType);
      case MyOrdersTabs.tomorrow:
        ref
            .read(tomorrowOrdersControllerProvider.notifier)
            .applyFilters(status: status, shiftType: shiftType);
    }
  }
}
