import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hcs/features/Home/Availability/presentation/controllers/availability_controller.dart';
import 'package:hcs/features/Home/Customer/presentation/widgets/service_card.dart';
import 'package:hcs/src/enums/service_type.dart';
import 'package:hcs/src/manager/app_strings.dart';
import 'package:hcs/src/routing/app_router.gr.dart';
import 'package:hcs/src/shared_widgets/custom_appbar.dart';
import 'package:hcs/src/theme/app_text_style.dart';

@RoutePage()
class HomeContentScreen extends ConsumerWidget {
  const HomeContentScreen({super.key});

  static const List<ServiceType> _services = [
    ServiceType.onCall,
    ServiceType.packages,
    ServiceType.deepClean,
    ServiceType.maintenance,
    ServiceType.overtime,
  ];

  /// The booking state is autoDispose: it is kept alive until the flow is left,
  /// otherwise the selected service is lost before the next screen listens.
  Future<void> _openService(
    BuildContext context,
    WidgetRef ref,
    ServiceType service,
  ) async {
    final bookingState = ref.listenManual(
      availabilityControllerProvider,
      (_, _) {},
    );
    ref
        .read(availabilityControllerProvider.notifier)
        .selectService(service.apiValue);
    await context.pushRoute(CustomerRoute(serviceType: service));
    bookingState.close();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: CustomAppbar(isHome: true, withouTitle: true),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                alignment: Alignment.centerLeft,
                padding: EdgeInsets.symmetric(vertical: 32.h),
                child: Text(
                  context.tr(AppStrings.chooseServices),
                  style: AppTextStyle.poppinsMedium20,
                ),
              ),
              ListView.separated(
                itemCount: _services.length,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  final service = _services[index];
                  return GestureDetector(
                    onTap: () => _openService(context, ref, service),
                    child: ServiceCard(serviceType: service),
                  );
                },
                separatorBuilder: (_, _) => 24.verticalSpace,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
