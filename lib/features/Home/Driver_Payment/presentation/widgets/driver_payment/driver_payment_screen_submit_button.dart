import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hcs/features/Home/Availability/presentation/controllers/availability_controller.dart';
import 'package:hcs/features/Home/Driver_Payment/presentation/controllers/drivers_payment_controllers.dart';
import 'package:hcs/features/Home/Driver_Payment/presentation/widgets/paginated_dropdown_drivers.dart';
import 'package:hcs/features/Home/Submit_Service/presentation/submit_service_controller.dart';
import 'package:hcs/features/Home/Submit_Service/presentation/submit_service_failure.dart';
import 'package:hcs/features/Home/Submit_Service/presentation/utils/submit_service_strings.dart';
import 'package:hcs/gen/assets.gen.dart';
import 'package:hcs/src/enums/service_type.dart';
import 'package:hcs/src/manager/app_strings.dart';
import 'package:hcs/src/routing/app_router.gr.dart';
import 'package:hcs/src/shared_widgets/app_dialogs.dart';
import 'package:hcs/src/shared_widgets/custom_button.dart';

/// Submits the order. On success it goes back to Home and shows the success
/// dialog; on error it shows the error dialog.
class DriverPaymentScreenSubmitButton extends ConsumerWidget {
  const DriverPaymentScreenSubmitButton({super.key, required this.dropdownKey});

  static const double _onCallSuccessIconSize = 100;

  final GlobalKey<PaginatedDriverDropdownState> dropdownKey;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hasDriver = ref.watch(
      driversPaymentControllerProvider.select(
        (state) => state.selectedDriver != null,
      ),
    );
    final isSubmitting = ref.watch(
      submitServiceControllerProvider.select((state) => state.submit.isLoading),
    );
    final selectedServiceType = ref.watch(
      availabilityControllerProvider.select(
        (state) => state.selectedServiceType,
      ),
    );

    ref.listen(
      submitServiceControllerProvider.select((state) => state.submit),
      (previous, next) {
        switch (next) {
          case AsyncError(:final error):
            dropdownKey.currentState?.closeOverlay();
            AppDialogs.status(
              context,
              icon: Assets.images.errorX.svg(),
              message: error is SubmitServiceFailure
                  ? error.messageKey.tr()
                  : error.toString(),
            );
          case AsyncData() when previous is AsyncLoading:
            context.router.replaceAll([
              MainRoute(children: [const HomeRoute()]),
            ]);
            AppDialogs.status(
              context,
              icon:
                  selectedServiceType == ServiceType.onCall.apiValue ||
                      selectedServiceType == ServiceType.overtime.apiValue
                  ? Assets.images.greenSuccessful.svg(
                      width: _onCallSuccessIconSize,
                      height: _onCallSuccessIconSize,
                    )
                  : Assets.images.successful.svg(),
              message: SubmitServiceStrings.success.tr(),
            );
          default:
            break;
        }
      },
    );

    return CustomButton(
      title: AppStrings.submit.tr(),
      onPressed: !hasDriver || isSubmitting
          ? null
          : () {
              dropdownKey.currentState?.closeOverlay();
              ref
                  .read(submitServiceControllerProvider.notifier)
                  .submitService();
            },
    );
  }
}
