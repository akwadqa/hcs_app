import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hcs/features/Home/Availability/presentation/controllers/availability_controller.dart';
import 'package:hcs/features/Home/Customer/presentation/widgets/drop_down_textfield.dart';
import 'package:hcs/src/enums/service_type.dart';
import 'package:hcs/src/manager/app_strings.dart';
import 'package:hcs/src/theme/app_text_style.dart';

/// Read-only dropdown showing the selected service type.
class ServiceTypeMenu extends ConsumerWidget {
  const ServiceTypeMenu({super.key});

  static final List<String> _serviceTypes = [
    ServiceType.onCall,
    ServiceType.packages,
    ServiceType.deepClean,
    ServiceType.maintenance,
    ServiceType.overtime,
  ].map((type) => type.apiValue).toList();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedServiceType = ref.watch(
      availabilityControllerProvider.select((s) => s.selectedServiceType),
    );
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.tr(AppStrings.serviceType),
          style: AppTextStyle.poppinsMedium16,
        ),
        8.verticalSpace,
        DropDownField(
          enabled: false,
          items: _serviceTypes,
          itemLabel: (apiValue) =>
              ServiceType.fromApiValue(apiValue).labelKey.tr(),
          value: selectedServiceType,
        ),
      ],
    );
  }
}
