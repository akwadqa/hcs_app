import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hcs/features/MyOrders/presentation/controllers/tomorrow_orders_controller.dart';
import 'package:hcs/features/MyOrders/presentation/widgets/my_orders/my_orders_orders_list.dart';

/// "Tomorrow" tab of the My Orders screen.
class CanceledOrdersScreen extends ConsumerStatefulWidget {
  const CanceledOrdersScreen({super.key});

  @override
  ConsumerState<CanceledOrdersScreen> createState() =>
      _CanceledOrdersScreenState();
}

class _CanceledOrdersScreenState extends ConsumerState<CanceledOrdersScreen> {
  @override
  void initState() {
    super.initState();
    Future(_reload);
  }

  Future<void> _reload() async {
    await ref
        .read(tomorrowOrdersControllerProvider.notifier)
        .fetchTomorrowOrders(page: 1);
  }

  @override
  Widget build(BuildContext context) {
    final orders = ref.watch(
      tomorrowOrdersControllerProvider.select((state) => state.orders),
    );
    return MyOrdersOrdersList(
      orders: orders,
      onReload: _reload,
      onRefresh: () =>
          ref.read(tomorrowOrdersControllerProvider.notifier).refreshTomorrow(),
      onLoadMore: () => ref
          .read(tomorrowOrdersControllerProvider.notifier)
          .onLoadMoreTomorrowOrders(),
    );
  }
}
