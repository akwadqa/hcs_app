import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hcs/features/Home/Availability/data/models/week_day.dart';
import 'package:hcs/features/Home/Availability/presentation/controllers/availability_controller.dart';
import 'package:hcs/src/manager/app_strings.dart';
import 'package:hcs/src/theme/app_colors.dart';
import 'package:hcs/src/theme/app_text_style.dart';

/// Lowercase English week day names, as sent to the API.
final List<String> weekDays = WeekDay.values.map((d) => d.apiValue).toList();

class DaysSelectionChips extends ConsumerWidget {
  const DaysSelectionChips({super.key});

  static const int _columns = 2;
  static const double _aspectRatio = 3.5;
  static const double _radius = 8;
  static const double _borderWidth = 1.5;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedDays = ref.watch(
      availabilityControllerProvider.select((s) => s.selectedDays),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.tr(AppStrings.chooseDays),
          style: AppTextStyle.poppinsMedium16,
        ),
        8.verticalSpace,
        GridView.builder(
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: _columns,
            childAspectRatio: _aspectRatio,
          ),
          shrinkWrap: true,
          itemCount: WeekDay.values.length,
          itemBuilder: (context, index) {
            final day = WeekDay.values[index];
            final isSelected = selectedDays.contains(day.apiValue);

            return GestureDetector(
              onTap: () => ref
                  .read(availabilityControllerProvider.notifier)
                  .toggleDaySelection(day.apiValue),
              child: Container(
                margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 6),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppColors.white
                      : AppColors.unSelectedGrey,
                  borderRadius: BorderRadius.circular(_radius),
                  border: isSelected
                      ? Border.all(
                          color: AppColors.blueTitle,
                          width: _borderWidth,
                        )
                      : null,
                ),
                child: Text(
                  day.labelKey.tr(),
                  style: AppTextStyle.poppinsRegular16.copyWith(
                    color: isSelected
                        ? AppColors.blackText
                        : AppColors.unSelectedText,
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
