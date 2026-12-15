import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hcs/features/Home/deep_clean/presentation/controller/deep_clean_controller.dart';
import 'package:hcs/features/Home/deep_clean/presentation/utils/deep_clean_strings.dart';
import 'package:hcs/features/Home/deep_clean/presentation/widgets/date_picker_field.dart';
import 'package:hcs/features/Home/deep_clean/presentation/widgets/shift_selector.dart';
import 'package:hcs/src/enums/service_type.dart';
import 'package:hcs/src/manager/app_strings.dart';
import 'package:hcs/src/theme/app_colors.dart';
import 'package:hcs/src/theme/app_text_style.dart';

/// Service type (read only), shift and date of a Deep Clean / Maintenance
/// order.
class DeepCleanScreenForm extends ConsumerWidget {
  const DeepCleanScreenForm({super.key, required this.mode});

  static const double _serviceTypeHeight = 45;
  static const double _serviceTypePadding = 12;
  static const double _serviceTypeRadius = 8;

  final HomeServiceMode mode;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedShift = ref.watch(
      deepCleanControllerProvider.select((state) => state.selectedShift),
    );
    final selectedDate = ref.watch(
      deepCleanControllerProvider.select((state) => state.selectedDate),
    );
    final notifier = ref.read(deepCleanControllerProvider.notifier);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        20.verticalSpace,
        const _DeepCleanScreenFormTitle(AppStrings.serviceType),
        8.verticalSpace,
        Container(
          width: double.infinity,
          height: _serviceTypeHeight,
          padding: const EdgeInsets.all(_serviceTypePadding),
          alignment: AlignmentDirectional.centerStart,
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(_serviceTypeRadius),
          ),
          child: Text(
            mode.labelKey.tr(),
            style: AppTextStyle.poppinsMedium14.copyWith(
              color: AppColors.black,
            ),
          ),
        ),
        20.verticalSpace,
        const _DeepCleanScreenFormTitle(AppStrings.shiftType),
        8.verticalSpace,
        ShiftSelector(
          selectedShift: selectedShift,
          onShiftSelected: notifier.selectShift,
        ),
        20.verticalSpace,
        const _DeepCleanScreenFormTitle(AppStrings.date),
        8.verticalSpace,
        DatePickerField(
          selectedDate: selectedDate,
          onDateSelected: notifier.selectDate,
        ),
      ],
    );
  }
}

class _DeepCleanScreenFormTitle extends StatelessWidget {
  const _DeepCleanScreenFormTitle(this.titleKey);

  final String titleKey;

  @override
  Widget build(BuildContext context) {
    return Text(
      titleKey.tr(),
      style: AppTextStyle.poppinsMedium16.copyWith(color: AppColors.black),
    );
  }
}
