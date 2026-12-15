import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hcs/features/MyOrders/presentation/controllers/cancelling_order_controller.dart';
import 'package:hcs/features/MyOrders/presentation/controllers/order_details_controller.dart';
import 'package:hcs/features/MyOrders/presentation/utils/my_orders_strings.dart';
import 'package:hcs/features/MyOrders/presentation/widgets/order_details/order_details_screen_bottom_bar.dart';
import 'package:hcs/features/MyOrders/presentation/widgets/order_details/order_details_screen_content.dart';
import 'package:hcs/features/MyOrders/presentation/widgets/share_to_whatsapp.dart';
import 'package:hcs/gen/assets.gen.dart';
import 'package:hcs/src/manager/app_strings.dart';
import 'package:hcs/src/network/exception/dio_exceptions.dart';
import 'package:hcs/src/shared_widgets/app_dialogs.dart';
import 'package:hcs/src/shared_widgets/app_error_widget.dart';
import 'package:hcs/src/shared_widgets/custom_appbar.dart';
import 'package:hcs/src/shared_widgets/fade_circle_loading_indicator.dart';

@RoutePage()
class OrderDetailsScreen extends ConsumerStatefulWidget {
  final String serviceOrderID;
  const OrderDetailsScreen({super.key, required this.serviceOrderID});

  @override
  ConsumerState<OrderDetailsScreen> createState() => _OrderDetailsScreenState();
}

class _OrderDetailsScreenState extends ConsumerState<OrderDetailsScreen> {
  static const double _successIconSize = 100;

  @override
  void initState() {
    super.initState();
    Future(_fetchDetails);
  }

  void _fetchDetails() {
    ref
        .read(orderDetailsControllerProvider.notifier)
        .fetchOrdersDetails(serviceOrderID: widget.serviceOrderID);
  }

  String _errorMessage(Object error) {
    if (error is AppException) {
      return error.message ?? MyOrdersStrings.unexpectedError.tr();
    }
    return error.toString();
  }

  void _onCancelStateChanged(
    AsyncValue<void>? previous,
    AsyncValue<void> next,
  ) {
    switch (next) {
      case AsyncData():
        _fetchDetails();
        AppDialogs.status(
          context,
          icon: Assets.images.redSuccessful.svg(
            width: _successIconSize,
            height: _successIconSize,
          ),
          message: MyOrdersStrings.orderCancelled.tr(),
        );
      case AsyncError(:final error):
        AppDialogs.status(
          context,
          icon: Assets.images.errorX.svg(),
          message: _errorMessage(error),
        );
      case AsyncLoading():
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final details = ref.watch(
      orderDetailsControllerProvider.select((state) => state.details),
    );
    ref.listen(cancellingOrderControllerProvider, _onCancelStateChanged);

    return Scaffold(
      appBar: CustomAppbar(
        hasBackArrow: true,
        title: context.tr(AppStrings.orderDetails),
        withTabs: false,
        actions: switch (details) {
          AsyncData(:final value) => [
            ShareToWhatsApp(
              serviceOrderId: widget.serviceOrderID,
              orderDetails: value,
            ),
          ],
          _ => null,
        },
      ),
      body: details.when(
        data: (data) => OrderDetailsScreenContent(
          serviceOrderID: widget.serviceOrderID,
          details: data,
        ),
        error: (_, _) => AppErrorWidget(onTap: _fetchDetails),
        loading: () => const Center(child: FadeCircleLoadingIndicator()),
      ),
      bottomNavigationBar: OrderDetailsScreenBottomBar(
        serviceOrderID: widget.serviceOrderID,
      ),
    );
  }
}
