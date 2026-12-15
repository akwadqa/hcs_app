import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hcs/features/MyOrders/presentation/controllers/appointment_controller.dart';
import 'package:hcs/features/MyOrders/presentation/utils/my_orders_strings.dart';
import 'package:hcs/features/MyOrders/presentation/widgets/appointment_card.dart';
import 'package:hcs/gen/assets.gen.dart';
import 'package:hcs/src/shared_widgets/app_error_widget.dart';
import 'package:hcs/src/shared_widgets/app_pagination_widget.dart';
import 'package:hcs/src/shared_widgets/custom_appbar.dart';
import 'package:hcs/src/shared_widgets/fade_circle_loading_indicator.dart';

/// Paginated staff appointment logs of one order.
@RoutePage()
class AppoinmentScreen extends ConsumerStatefulWidget {
  final String serviceOrderID;

  const AppoinmentScreen({super.key, required this.serviceOrderID});

  @override
  ConsumerState<AppoinmentScreen> createState() => _AppoinmentScreenState();
}

class _AppoinmentScreenState extends ConsumerState<AppoinmentScreen> {
  @override
  void initState() {
    super.initState();
    Future(_reload);
  }

  Future<void> _reload() async {
    await ref
        .read(appointmentControllerProvider.notifier)
        .fetchAppontments(serviceOrderID: widget.serviceOrderID, page: 1);
  }

  @override
  Widget build(BuildContext context) {
    final appointments = ref.watch(
      appointmentControllerProvider.select((state) => state.appointments),
    );

    return Scaffold(
      appBar: CustomAppbar(
        hasBackArrow: true,
        title: context.tr(MyOrdersStrings.appointmentDetails),
      ),
      body: appointments.when(
        data: (data) {
          if (data.isEmpty) {
            return RefreshIndicator(
              onRefresh: _reload,
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                children: [
                  SizedBox(height: 50.h),
                  Center(child: Assets.images.noDataMin.image()),
                ],
              ),
            );
          }

          return AppPaginationWidget(
            onLoading: (_) => ref
                .read(appointmentControllerProvider.notifier)
                .onLoadMoreApprovedOrders(widget.serviceOrderID),
            child: ListView.builder(
              physics: const AlwaysScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount: data.length,
              itemBuilder: (context, index) => AppointmentCard(
                appointmentData: data[index],
                serviceOrderID: widget.serviceOrderID,
              ),
            ),
          );
        },
        error: (_, _) => AppErrorWidget(onTap: _reload),
        loading: () => const Center(child: FadeCircleLoadingIndicator()),
      ),
    );
  }
}
