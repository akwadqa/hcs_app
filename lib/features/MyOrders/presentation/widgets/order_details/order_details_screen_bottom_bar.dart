import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hcs/features/MyOrders/presentation/controllers/cancelling_order_controller.dart';
import 'package:hcs/features/MyOrders/presentation/controllers/order_details_controller.dart';
import 'package:hcs/features/MyOrders/presentation/utils/my_orders_strings.dart';
import 'package:hcs/src/enums/orders_status_enums.dart';
import 'package:hcs/src/manager/app_strings.dart';
import 'package:hcs/src/routing/app_router.gr.dart';
import 'package:hcs/src/shared_widgets/app_dialogs.dart';
import 'package:hcs/src/shared_widgets/custom_button.dart';
import 'package:hcs/src/theme/app_colors.dart';

/// "Appointment" and "Cancel order" buttons of the order details screen.
/// Only completed / pending-outstanding orders can be cancelled.
class OrderDetailsScreenBottomBar extends ConsumerWidget {
  const OrderDetailsScreenBottomBar({super.key, required this.serviceOrderID});

  final String serviceOrderID;

  static bool _canCancel(String? status) =>
      status == OrderStatus.completed.label ||
      status == OrderStatus.pendingOutstanding.label;

  Future<void> _confirmCancel(BuildContext context, WidgetRef ref) async {
    final confirmed = await AppDialogs.confirm(
      context,
      title: AppStrings.cancelOrder.tr(),
      message: MyOrdersStrings.cancelOrderConfirm.tr(),
      cancelText: AppStrings.no.tr(),
      confirmText: AppStrings.yes.tr(),
    );
    if (!confirmed || !context.mounted) return;
    ref
        .read(cancellingOrderControllerProvider.notifier)
        .orderCancelltion(serviceOrderID: serviceOrderID);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isCancelling = ref.watch(
      cancellingOrderControllerProvider.select((state) => state.isLoading),
    );
    final isLoadingDetails = ref.watch(
      orderDetailsControllerProvider.select((state) => state.details.isLoading),
    );
    final canCancel = _canCancel(
      ref.watch(
        orderDetailsControllerProvider.select(
          (state) => state.details.value?.status,
        ),
      ),
    );

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 17.h, horizontal: 26.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          if (!isLoadingDetails)
            Expanded(
              child: CustomButton(
                title: MyOrdersStrings.appointment.tr(),
                buttonColor: AppColors.blueText,
                onPressed: () => context.pushRoute(
                  AppoinmentRoute(serviceOrderID: serviceOrderID),
                ),
              ),
            ),
          if (canCancel) ...[
            5.horizontalSpace,
            Expanded(
              child: CustomButton(
                title: AppStrings.cancelOrder.tr(),
                buttonColor: AppColors.red,
                onPressed: isCancelling
                    ? null
                    : () => _confirmCancel(context, ref),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
