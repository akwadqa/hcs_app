import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:hcs/features/MyOrders/domain/models/services_order/services_order_model.dart';
import 'package:hcs/features/MyOrders/presentation/widgets/order_card.dart';
import 'package:hcs/src/routing/app_router.gr.dart';

/// Order card that opens the order details when tapped.
class MyOrdersOrderTile extends StatelessWidget {
  const MyOrdersOrderTile({super.key, required this.order});

  final Order order;

  @override
  Widget build(BuildContext context) {
    final serviceOrderId = order.serviceOrderId;
    return GestureDetector(
      onTap: serviceOrderId == null
          ? null
          : () => context.pushRoute(
              OrderDetailsRoute(serviceOrderID: serviceOrderId),
            ),
      child: OrderCard(order: order),
    );
  }
}
