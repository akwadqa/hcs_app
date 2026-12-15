import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hcs/features/MyOrders/presentation/controllers/custom_date_orders_controller.dart';
import 'package:hcs/features/MyOrders/presentation/widgets/my_orders/my_orders_order_tile.dart';
import 'package:hcs/gen/assets.gen.dart';
import 'package:hcs/src/shared_widgets/app_error_widget.dart';
import 'package:hcs/src/shared_widgets/app_pagination_widget.dart';
import 'package:hcs/src/shared_widgets/fade_circle_loading_indicator.dart';

/// "Pick date" tab of the My Orders screen.
class CustomDateOrdersScreen extends ConsumerWidget {
  const CustomDateOrdersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final orders = ref.watch(
      customDateOrdersControllerProvider.select((state) => state.orders),
    );

    Future<bool> refresh() =>
        ref.read(customDateOrdersControllerProvider.notifier).refresh();

    return orders.when(
      error: (_, _) => AppErrorWidget(
        onTap: () => ref
            .read(customDateOrdersControllerProvider.notifier)
            .fetchOrdersForDate(date: null),
      ),
      loading: () => const Center(child: FadeCircleLoadingIndicator()),
      data: (orders) => AppPaginationWidget(
        enablePullDown: true,
        onRefresh: refresh,
        onLoading: (_) =>
            ref.read(customDateOrdersControllerProvider.notifier).loadMore(),
        child: orders.isEmpty
            ? RefreshIndicator(
                onRefresh: refresh,
                child: Center(child: Assets.images.noDataMin.image()),
              )
            : ListView.builder(
                shrinkWrap: true,
                itemCount: orders.length,
                itemBuilder: (context, index) =>
                    MyOrdersOrderTile(order: orders[index]),
              ),
      ),
    );
  }
}
