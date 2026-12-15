import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hcs/features/Home/Availability/presentation/controllers/availability_controller.dart';
import 'package:hcs/features/Home/Employees/data/models/employees_model.dart';
import 'package:hcs/features/Home/Employees/presentation/controllers/employees_controller.dart';
import 'package:hcs/src/theme/app_colors.dart';
import 'package:hcs/src/theme/app_text_style.dart';

/// A selectable employee row. Selecting it also adds the employee to the
/// remaining Packages dates.
class EmployeeBarChip extends ConsumerWidget {
  final Employee employee;
  final VoidCallback? onTap;
  final bool enabled;

  const EmployeeBarChip({
    super.key,
    required this.employee,
    this.onTap,
    required this.enabled,
  });

  void _toggle(WidgetRef ref) {
    final employees = ref.read(employeesControllerProvider.notifier);
    final availability = ref.read(availabilityControllerProvider.notifier);
    if (enabled) {
      employees.unSelectEmployee(employee);
      availability.removeEmployeeFromCurrentDates(employee);
    } else {
      employees.selectEmployee(employee);
      availability.addEmployeeToCurrentDates(employee);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return GestureDetector(
      onTap: () => _toggle(ref),
      child: Container(
        width: 345.w,
        height: 48.h,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8.r),
          color: enabled ? AppColors.white : AppColors.unSelectedGrey,
          border: Border.all(
            style: enabled ? BorderStyle.solid : BorderStyle.none,
            color: AppColors.primary,
          ),
        ),
        child: Text(
          employee.employeeName,
          style: AppTextStyle.poppinsRegular16.copyWith(
            color: enabled ? AppColors.blackText : AppColors.unSelectedText,
          ),
        ),
      ),
    );
  }
}
