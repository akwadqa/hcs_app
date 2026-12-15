import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hcs/features/Home/Employees/presentation/controllers/employees_controller.dart';
import 'package:hcs/features/Home/Employees/presentation/pages/employees_screen.dart';

/// Removable chips of the selected employees.
class EmployeesScreenSelectedEmployees extends ConsumerWidget {
  const EmployeesScreenSelectedEmployees({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedEmployees = ref.watch(
      employeesControllerProvider.select((s) => s.selectedEmployees),
    );

    return Align(
      alignment: Alignment.centerLeft,
      child: Wrap(
        alignment: WrapAlignment.start,
        spacing: 8.w,
        runSpacing: 5.h,
        children: selectedEmployees
            .map(
              (employee) => SelectedEmployeeCard(
                name: employee.employeeName,
                onTap: () => ref
                    .read(employeesControllerProvider.notifier)
                    .unSelectEmployee(employee),
              ),
            )
            .toList(),
      ),
    );
  }
}
