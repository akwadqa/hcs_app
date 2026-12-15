import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hcs/features/Home/Availability/presentation/controllers/availability_controller.dart';
import 'package:hcs/features/Home/deep_clean/domain/models/service_item_model.dart';
import 'package:hcs/features/Home/deep_clean/presentation/controller/deep_clean_controller.dart';
import 'package:hcs/features/Home/deep_clean/presentation/utils/deep_clean_strings.dart';
import 'package:hcs/features/Home/deep_clean/presentation/widgets/add_another_service_button.dart';
import 'package:hcs/features/Home/deep_clean/presentation/widgets/service_picker_card.dart';
import 'package:hcs/src/enums/service_type.dart';
import 'package:hcs/src/theme/app_colors.dart';
import 'package:hcs/src/theme/app_text_style.dart';

/// One picker card per chosen service (+ quantity for Maintenance) and the
/// "add another service" button.
class ServiceDetailsScreenCards extends ConsumerWidget {
  const ServiceDetailsScreenCards({super.key, required this.services});

  final List<ServiceItemModel> services;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final deepCleanState = ref.watch(deepCleanControllerProvider);
    final selectedServices = deepCleanState.selectedServices;
    final selectedServiceType = ref.watch(
      availabilityControllerProvider.select((v) => v.selectedServiceType),
    );
    final mode = HomeServiceMode.fromSelectedServiceType(selectedServiceType);
    final notifier = ref.read(deepCleanControllerProvider.notifier);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          DeepCleanStrings.addServices.tr(),
          style: AppTextStyle.poppinsRegular22.copyWith(color: AppColors.black),
        ),
        16.verticalSpace,
        for (final (index, selected) in selectedServices.indexed)
          Padding(
            padding: EdgeInsets.only(bottom: 16.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ServicePickerCard(
                  services: services,
                  selected: selected,
                  onChanged: (service) =>
                      notifier.selectServiceAt(index, service),
                  onRemove: selectedServices.length > 1
                      ? () => notifier.removeServiceCard(index)
                      : null,
                ),
                if (mode.showQtyField && selected != null) ...[
                  8.verticalSpace,
                  _ServiceDetailsScreenQuantityField(
                    initial: deepCleanState.qtyFor(selected.itemCode),
                    onChanged: (qty) => notifier.setQty(selected.itemCode, qty),
                  ),
                ],
              ],
            ),
          ),
        8.verticalSpace,
        AddAnotherServiceButton(onTap: notifier.addServiceCard),
      ],
    );
  }
}

class _ServiceDetailsScreenQuantityField extends StatelessWidget {
  const _ServiceDetailsScreenQuantityField({
    required this.initial,
    required this.onChanged,
  });

  static const int _defaultQty = 1;

  final int initial;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          DeepCleanStrings.numberOfDevices.tr(),
          style: AppTextStyle.poppinsMedium14.copyWith(color: AppColors.black),
        ),
        6.verticalSpace,
        TextFormField(
          initialValue: initial.toString(),
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          decoration: InputDecoration(
            hintText: DeepCleanStrings.quantityHint.tr(),
            filled: true,
            fillColor: AppColors.white,
            contentPadding: EdgeInsets.symmetric(
              horizontal: 12.w,
              vertical: 14.h,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.r),
              borderSide: BorderSide.none,
            ),
          ),
          onChanged: (value) => onChanged(int.tryParse(value) ?? _defaultQty),
        ),
      ],
    );
  }
}
