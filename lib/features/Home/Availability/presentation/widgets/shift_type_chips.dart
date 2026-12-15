import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hcs/features/Home/Availability/presentation/controllers/availability_controller.dart';
import 'package:hcs/features/Home/Availability/presentation/utils/availability_strings.dart';
import 'package:hcs/features/Home/Availability/presentation/utils/overtime_hours.dart';
import 'package:hcs/features/Home/Employees/presentation/controllers/employees_controller.dart';
import 'package:hcs/src/enums/service_type.dart';
import 'package:hcs/src/extenssions/widget_extensions.dart';
import 'package:hcs/src/manager/app_strings.dart';
import 'package:hcs/src/theme/app_colors.dart';
import 'package:hcs/src/theme/app_text_style.dart';

/// Shift chips (On Call and Overtime: Morning / Evening / Full Day; Packages:
/// Full Day / Part Time + a Morning / Evening sub-shift) and, for the Overtime
/// service, the hours field.
///
/// After 12:00, when the date is today, Morning and Full Day are hidden and
/// Morning is switched to Evening.
class ShiftTypeChips extends ConsumerWidget {
  const ShiftTypeChips({super.key});

  static const String _apiDateFormat = 'yyyy-MM-dd';
  static const int _eveningStartHour = 12;
  static const double _lockedOpacity = 0.45;

  static final List<String> _dailyShiftOptions = [
    ShiftType.morning,
    ShiftType.evening,
    ShiftType.fullDay,
  ].map((s) => s.apiValue).toList();

  static final List<String> _packageShiftOptions = [
    ShiftType.fullDay,
    ShiftType.partTime,
  ].map((s) => s.apiValue).toList();

  static final List<String> _partTimeShiftOptions = [
    ShiftType.morning,
    ShiftType.evening,
  ].map((s) => s.apiValue).toList();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDaily = ref.watch(
      availabilityControllerProvider.select((s) => s.isDailyService),
    );
    final isOvertime = ref.watch(
      availabilityControllerProvider.select((s) => s.isOvertimeService),
    );
    final selectedShift = ref.watch(
      availabilityControllerProvider.select((s) => s.selectedShiftType),
    );
    final generated =
        ref.watch(
          availabilityControllerProvider.select((s) => s.generatedDates),
        ) ??
        [];
    final selectedDate = ref.watch(
      availabilityControllerProvider.select((s) => s.selectedDate),
    );
    final selectedPartTimeShift = ref.watch(
      availabilityControllerProvider.select((s) => s.selectedPartTimeShift),
    );
    final hasAssignedEmployees = ref.watch(
      availabilityControllerProvider.select(
        (s) => s.assignedEmployeesPerDate != null,
      ),
    );
    final notifier = ref.read(availabilityControllerProvider.notifier);

    final dateFormat = DateFormat(_apiDateFormat);
    final now = DateTime.now();
    final today = dateFormat.format(now);
    final isAfternoon = now.hour > _eveningStartHour;
    final isEveningPackageDate =
        generated.any((d) => dateFormat.format(d) == today) && isAfternoon;
    final parsedSelectedDate = DateTime.tryParse(selectedDate);
    final isEveningDailyDate =
        parsedSelectedDate != null &&
        dateFormat.format(parsedSelectedDate) == today &&
        isAfternoon;
    final nowIsEvening = isDaily ? isEveningDailyDate : isEveningPackageDate;

    if (nowIsEvening && selectedShift == ShiftType.morning.apiValue) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        notifier.selectShift(ShiftType.evening.apiValue);
      });
    }

    final options = isDaily ? _dailyShiftOptions : _packageShiftOptions;
    final isPartTime = selectedShift.contains(ShiftType.partTime.apiValue);
    final lockPartTime = !isDaily && isPartTime && hasAssignedEmployees;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.tr(AppStrings.shiftType),
          style: AppTextStyle.poppinsMedium16,
        ),
        8.verticalSpace,
        Wrap(
          runSpacing: 12.h,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: options.map((shift) {
            final hidden =
                nowIsEvening &&
                (shift == ShiftType.morning.apiValue ||
                    shift == ShiftType.fullDay.apiValue);
            if (hidden) return const SizedBox();
            return _ShiftTypeChip(
              label: ShiftType.labelKeyFor(shift).tr(),
              isSelected:
                  shift == selectedShift || shift.startsWith(selectedShift),
              opacity: lockPartTime ? _lockedOpacity : 1,
              margin: const EdgeInsets.symmetric(horizontal: 8),
              onTap: lockPartTime
                  ? null
                  : () {
                      notifier.selectShift(shift);
                      if (isOvertime && shift != selectedShift) {
                        ref
                            .read(employeesControllerProvider.notifier)
                            .resetOvertimeHours();
                      }
                    },
            );
          }).toList(),
        ),
        if (!isDaily && isPartTime)
          Wrap(
            spacing: 10.w,
            runSpacing: 16.h,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: _partTimeShiftOptions.map((shift) {
              if (isEveningPackageDate && shift == ShiftType.morning.apiValue) {
                return const SizedBox.shrink();
              }
              return _ShiftTypeChip(
                label: ShiftType.labelKeyFor(shift).tr(),
                isSelected: shift == selectedPartTimeShift,
                onTap: () => notifier.selectPartTimeShift(shift),
              );
            }).toList(),
          ).symmetricPadding(vertical: 20),
        if (isOvertime)
          ShiftTypeChipsOvertimeField(
            // a new shift restarts the field with its default hours
            key: ValueKey(selectedShift),
            shift: selectedShift,
          ).onlyPadding(top: 20),
      ],
    );
  }
}

class _ShiftTypeChip extends StatelessWidget {
  const _ShiftTypeChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
    this.opacity = 1,
    this.margin,
  });

  final String label;
  final bool isSelected;
  final VoidCallback? onTap;
  final double opacity;
  final EdgeInsetsGeometry? margin;

  static const double _borderWidth = 0.5;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Opacity(
        opacity: opacity,
        child: Container(
          alignment: Alignment.center,
          margin: margin,
          width: 160.w,
          height: 48.h,
          decoration: BoxDecoration(
            color: isSelected ? AppColors.white : AppColors.unSelectedGrey,
            border: isSelected
                ? Border.all(color: AppColors.blueText, width: _borderWidth)
                : null,
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Text(
            label,
            style: AppTextStyle.poppinsRegular16.copyWith(
              color: isSelected ? AppColors.blueText : AppColors.unSelectedText,
            ),
          ),
        ),
      ),
    );
  }
}

/// Hours input of the Overtime service, prefilled with the default of [shift].
class ShiftTypeChipsOvertimeField extends ConsumerStatefulWidget {
  const ShiftTypeChipsOvertimeField({super.key, required this.shift});

  final String shift;

  @override
  ConsumerState<ShiftTypeChipsOvertimeField> createState() =>
      _ShiftTypeChipsOvertimeFieldState();
}

class _ShiftTypeChipsOvertimeFieldState
    extends ConsumerState<ShiftTypeChipsOvertimeField> {
  late final TextEditingController _controller = TextEditingController(
    text: OvertimeHours.resolve(
      shift: widget.shift,
      entered: ref.read(employeesControllerProvider).overtimeHours,
    ),
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _setHours(String value) =>
      ref.read(employeesControllerProvider.notifier).setOvertimeHours(value);

  @override
  Widget build(BuildContext context) {
    final isValid = ref.watch(
      employeesControllerProvider.select(
        (s) => OvertimeHours.isValid(
          shift: widget.shift,
          entered: s.overtimeHours,
        ),
      ),
    );
    return TextFormField(
      controller: _controller,
      keyboardType: const TextInputType.numberWithOptions(
        signed: true,
        decimal: true,
      ),
      textInputAction: TextInputAction.done,
      onChanged: _setHours,
      onFieldSubmitted: _setHours,
      decoration: InputDecoration(
        labelText: AvailabilityStrings.overtimeHours.tr(),
        errorText: isValid
            ? null
            : AvailabilityStrings.overtimeHoursRange.tr(
                namedArgs: {
                  AvailabilityStrings.minArg: '${OvertimeHours.min}',
                  AvailabilityStrings.maxArg:
                      '${OvertimeHours.maxFor(widget.shift)}',
                },
              ),
      ),
    );
  }
}
