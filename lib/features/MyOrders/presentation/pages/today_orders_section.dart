import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hcs/features/MyOrders/presentation/controllers/today_orders_controller.dart';
import 'package:hcs/features/MyOrders/presentation/widgets/my_orders/my_orders_orders_list.dart';

/// "Today" tab of the My Orders screen.
class AcceptedOrdersScreen extends ConsumerStatefulWidget {
  const AcceptedOrdersScreen({super.key});

  @override
  ConsumerState<AcceptedOrdersScreen> createState() =>
      _AcceptedOrdersScreenState();
}

class _AcceptedOrdersScreenState extends ConsumerState<AcceptedOrdersScreen> {
  @override
  void initState() {
    super.initState();
    Future(_reload);
  }

  Future<void> _reload() async {
    await ref
        .read(todayOrdersControllerProvider.notifier)
        .fetchTodayOrders(page: 1);
  }

  @override
  Widget build(BuildContext context) {
    final orders = ref.watch(
      todayOrdersControllerProvider.select((state) => state.orders),
    );
    return MyOrdersOrdersList(
      orders: orders,
      onReload: _reload,
      onRefresh: () =>
          ref.read(todayOrdersControllerProvider.notifier).refreshToday(),
      onLoadMore: () => ref
          .read(todayOrdersControllerProvider.notifier)
          .onLoadMoreTodayOrders(),
    );
  }
}
