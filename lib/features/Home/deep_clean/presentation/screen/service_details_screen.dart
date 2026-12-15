import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hcs/features/Home/deep_clean/presentation/controller/deep_clean_controller.dart';
import 'package:hcs/features/Home/deep_clean/presentation/utils/deep_clean_strings.dart';
import 'package:hcs/features/Home/deep_clean/presentation/widgets/service_details/service_details_screen_cards.dart';
import 'package:hcs/src/manager/app_strings.dart';
import 'package:hcs/src/routing/app_router.gr.dart';
import 'package:hcs/src/shared_widgets/app_error_widget.dart';
import 'package:hcs/src/shared_widgets/custom_appbar.dart';
import 'package:hcs/src/shared_widgets/custom_button.dart';
import 'package:hcs/src/shared_widgets/fade_circle_loading_indicator.dart';

@RoutePage()
class ServiceDetailsScreen extends ConsumerStatefulWidget {
  const ServiceDetailsScreen({super.key});

  @override
  ConsumerState<ServiceDetailsScreen> createState() =>
      _ServiceDetailsScreenState();
}

class _ServiceDetailsScreenState extends ConsumerState<ServiceDetailsScreen> {
  @override
  void initState() {
    super.initState();
    Future(
      () =>
          ref.read(deepCleanControllerProvider.notifier).fetchServicesIfEmpty(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final services = ref.watch(
      deepCleanControllerProvider.select((state) => state.services),
    );

    return Scaffold(
      appBar: CustomAppbar(
        hasBackArrow: true,
        title: DeepCleanStrings.serviceDetails.tr(),
      ),
      body: switch (services) {
        AsyncLoading() => const Center(child: FadeCircleLoadingIndicator()),
        AsyncError() => AppErrorWidget(
          onTap: ref.read(deepCleanControllerProvider.notifier).fetchServices,
        ),
        _ => Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: ServiceDetailsScreenCards(
                    services: services.value ?? const [],
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(vertical: 10.h),
                child: const _ServiceDetailsScreenNextButton(),
              ),
            ],
          ),
        ),
      },
    );
  }
}

class _ServiceDetailsScreenNextButton extends ConsumerWidget {
  const _ServiceDetailsScreenNextButton();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final canGoToSummary = ref.watch(
      deepCleanControllerProvider.select((state) => state.canGoToSummary),
    );
    return CustomButton(
      title: AppStrings.next.tr(),
      onPressed: canGoToSummary
          ? () => context.pushRoute(const OrderSummaryRoute())
          : null,
    );
  }
}
