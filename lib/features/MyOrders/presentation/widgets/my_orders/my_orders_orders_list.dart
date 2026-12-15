import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hcs/features/MyOrders/domain/models/services_order/services_order_model.dart';
import 'package:hcs/features/MyOrders/presentation/widgets/my_orders/my_orders_order_tile.dart';
import 'package:hcs/gen/assets.gen.dart';
import 'package:hcs/src/shared_widgets/app_error_widget.dart';
import 'package:hcs/src/shared_widgets/app_pagination_widget.dart';
import 'package:hcs/src/shared_widgets/fade_circle_loading_indicator.dart';

/// Paginated orders list of the Today / Tomorrow tabs.
class MyOrdersOrdersList extends StatelessWidget {
  const MyOrdersOrdersList({
    super.key,
    required this.orders,
    required this.onReload,
    required this.onRefresh,
    required this.onLoadMore,
  });

  final AsyncValue<List<Order>> orders;

  /// Reloads the first page (error retry and pull-to-refresh when empty).
  final Future<void> Function() onReload;

  /// Pull-to-refresh of a non-empty list.
  final Future<bool> Function() onRefresh;
  final Future<bool> Function() onLoadMore;

  @override
  Widget build(BuildContext context) {
    return orders.when(
      error: (_, _) => AppErrorWidget(onTap: onReload),
      loading: () => const Center(child: FadeCircleLoadingIndicator()),
      data: (orders) {
        if (orders.isEmpty) {
          return RefreshIndicator(
            onRefresh: onReload,
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              children: [Assets.images.noDataMin.image()],
            ),
          );
        }
        return AppPaginationWidget(
          enablePullDown: true,
          onRefresh: onRefresh,
          onLoading: (_) => onLoadMore(),
          child: ListView.builder(
            itemCount: orders.length,
            itemBuilder: (context, index) =>
                MyOrdersOrderTile(order: orders[index]),
          ),
        );
      },
    );
  }
}
