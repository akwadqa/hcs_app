import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hcs/features/Home/deep_clean/presentation/utils/deep_clean_strings.dart';
import 'package:hcs/src/theme/app_colors.dart';

class DatePickerField extends StatelessWidget {
  final DateTime? selectedDate;
  final ValueChanged<DateTime> onDateSelected;

  const DatePickerField({
    super.key,
    required this.selectedDate,
    required this.onDateSelected,
  });

  static const String _displayPattern = 'dd/MM/yyyy';
  static const Duration _selectableRange = Duration(days: 365);

  @override
  Widget build(BuildContext context) {
    final selectedDate = this.selectedDate;
    return InkWell(
      onTap: () async {
        final now = DateTime.now();
        final picked = await showDatePicker(
          context: context,
          initialDate: selectedDate ?? now,
          firstDate: now,
          lastDate: now.add(_selectableRange),
        );
        if (picked != null) onDateSelected(picked);
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 14.h),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                selectedDate != null
                    ? DateFormat(_displayPattern).format(selectedDate)
                    : DeepCleanStrings.selectDate.tr(),
              ),
            ),
            Icon(Icons.calendar_today, color: AppColors.primary, size: 20.sp),
          ],
        ),
      ),
    );
  }
}
