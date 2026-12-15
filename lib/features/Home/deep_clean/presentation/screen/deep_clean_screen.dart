import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hcs/features/Home/Availability/presentation/controllers/availability_controller.dart';
import 'package:hcs/features/Home/deep_clean/presentation/controller/deep_clean_controller.dart';
import 'package:hcs/features/Home/deep_clean/presentation/utils/deep_clean_strings.dart';
import 'package:hcs/features/Home/deep_clean/presentation/widgets/deep_clean/deep_clean_screen_form.dart';
import 'package:hcs/src/enums/service_type.dart';
import 'package:hcs/src/manager/app_strings.dart';
import 'package:hcs/src/routing/app_router.gr.dart';
import 'package:hcs/src/shared_widgets/app_error_widget.dart';
import 'package:hcs/src/shared_widgets/custom_appbar.dart';
import 'package:hcs/src/shared_widgets/custom_button.dart';
import 'package:hcs/src/shared_widgets/fade_circle_loading_indicator.dart';

@RoutePage()
class DeepCleanScreen extends ConsumerStatefulWidget {
  const DeepCleanScreen({super.key});

  @override
  ConsumerState<DeepCleanScreen> createState() => _DeepCleanScreenState();
}

class _DeepCleanScreenState extends ConsumerState<DeepCleanScreen> {
  @override
  void initState() {
    super.initState();
    Future(
      () => ref.read(deepCleanControllerProvider.notifier).fetchServices(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final services = ref.watch(
      deepCleanControllerProvider.select((state) => state.services),
    );
    final selectedServiceType = ref.watch(
      availabilityControllerProvider.select((v) => v.selectedServiceType),
    );
    final mode = HomeServiceMode.fromSelectedServiceType(selectedServiceType);

    return Scaffold(
      appBar: CustomAppbar(hasBackArrow: true, title: mode.labelKey.tr()),
      body: switch (services) {
        AsyncLoading() => const Center(child: FadeCircleLoadingIndicator()),
        AsyncError() => AppErrorWidget(
          onTap: () =>
              ref.read(deepCleanControllerProvider.notifier).fetchServices(),
        ),
        _ => Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: DeepCleanScreenForm(mode: mode),
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(vertical: 10.h),
                child: const _DeepCleanScreenNextButton(),
              ),
            ],
          ),
        ),
      },
    );
  }
}

class _DeepCleanScreenNextButton extends ConsumerWidget {
  const _DeepCleanScreenNextButton();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isFirstStepValid = ref.watch(
      deepCleanControllerProvider.select((state) => state.isFirstStepValid),
    );
    return CustomButton(
      title: AppStrings.next.tr(),
      onPressed: isFirstStepValid
          ? () => context.pushRoute(const ServiceDetailsRoute())
          : null,
    );
  }
}
