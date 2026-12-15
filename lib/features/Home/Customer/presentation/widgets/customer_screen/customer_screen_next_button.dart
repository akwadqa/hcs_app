import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hcs/features/Home/Availability/data/models/packages_model.dart';
import 'package:hcs/features/Home/Availability/presentation/controllers/availability_controller.dart';
import 'package:hcs/features/Home/Customer/presentation/controllers/customer_controller.dart';
import 'package:hcs/src/enums/service_type.dart';
import 'package:hcs/src/manager/app_strings.dart';
import 'package:hcs/src/routing/app_router.gr.dart';
import 'package:hcs/src/shared_widgets/custom_button.dart';

/// Goes to the Deep Clean flow or to the employees screen once a customer is
/// selected.
class CustomerScreenNextButton extends ConsumerWidget {
  const CustomerScreenNextButton({super.key, required this.serviceType});

  final ServiceType serviceType;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedPackageId = ref.watch(
      availabilityControllerProvider.select((s) => s.selectedPackage?.id),
    );
    final hasSelectedCustomer = ref.watch(
      customerControllerProvider.select((s) => s.selectedCustomer != null),
    );
    final isServiceItemsFlow =
        serviceType == ServiceType.deepClean ||
        serviceType == ServiceType.maintenance ||
        selectedPackageId == PackageIds.deepClean;

    return CustomButton(
      title: tr(context: context, AppStrings.next),
      onPressed: hasSelectedCustomer
          ? () => context.pushRoute(
              isServiceItemsFlow ? const DeepCleanRoute() : EmployeesRoute(),
            )
          : null,
    );
  }
}
