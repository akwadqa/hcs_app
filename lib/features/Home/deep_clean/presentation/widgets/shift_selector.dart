import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hcs/features/Home/deep_clean/presentation/controller/deep_clean_state.dart';
import 'package:hcs/src/theme/app_colors.dart';
import 'package:hcs/src/theme/app_text_style.dart';

class ShiftSelector extends StatelessWidget {
  final DeepCleanShift? selectedShift;
  final ValueChanged<DeepCleanShift> onShiftSelected;

  const ShiftSelector({
    super.key,
    required this.selectedShift,
    required this.onShiftSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _ShiftSelectorChip(
            shift: DeepCleanShift.morning,
            selected: selectedShift == DeepCleanShift.morning,
            onTap: onShiftSelected,
          ),
        ),
        12.horizontalSpace,
        Expanded(
          child: _ShiftSelectorChip(
            shift: DeepCleanShift.evening,
            selected: selectedShift == DeepCleanShift.evening,
            onTap: onShiftSelected,
          ),
        ),
      ],
    );
  }
}

class _ShiftSelectorChip extends StatelessWidget {
  const _ShiftSelectorChip({
    required this.shift,
    required this.selected,
    required this.onTap,
  });

  final DeepCleanShift shift;
  final bool selected;
  final ValueChanged<DeepCleanShift> onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onTap(shift),
      borderRadius: BorderRadius.circular(8.r),
      child: Container(
        height: 50.h,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? AppColors.white : AppColors.deepCleanGrey100,
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(
            color: selected ? AppColors.primary : AppColors.transparent,
          ),
        ),
        child: Text(
          shift.labelKey.tr(),
          style: selected
              ? AppTextStyle.poppinsSemiBold16.copyWith(
                  color: AppColors.primary,
                )
              : AppTextStyle.poppinsRegular16.copyWith(
                  color: AppColors.materialGrey,
                ),
        ),
      ),
    );
  }
}
