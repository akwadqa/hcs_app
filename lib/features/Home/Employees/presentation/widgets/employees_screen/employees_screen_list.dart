import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hcs/features/Home/Employees/presentation/controllers/employees_controller.dart';
import 'package:hcs/features/Home/Employees/presentation/widgets/employee_bar_chips.dart';
import 'package:hcs/gen/assets.gen.dart';
import 'package:hcs/src/shared_widgets/app_error_widget.dart';
import 'package:hcs/src/shared_widgets/app_pagination_widget.dart';
import 'package:hcs/src/shared_widgets/fade_circle_loading_indicator.dart';

/// Paginated list of available employees.
class EmployeesScreenList extends ConsumerWidget {
  const EmployeesScreenList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final employees = ref.watch(
      employeesControllerProvider.select((s) => s.employees),
    );
    final selectedEmployees = ref.watch(
      employeesControllerProvider.select((s) => s.selectedEmployees),
    );
    final notifier = ref.read(employeesControllerProvider.notifier);

    return employees.when(
      data: (employees) {
        if (employees.isEmpty) return Assets.images.noDataMin.image();
        return Expanded(
          child: AppPaginationWidget(
            onLoading: (_) => notifier.onLoadMoreEmployees(),
            child: ListView.separated(
              itemCount: employees.length,
              shrinkWrap: true,
              itemBuilder: (context, index) {
                final employee = employees[index];
                return EmployeeBarChip(
                  employee: employee,
                  enabled: selectedEmployees.contains(employee),
                );
              },
              separatorBuilder: (_, _) => 16.verticalSpace,
            ),
          ),
        );
      },
      loading: () => const Center(child: FadeCircleLoadingIndicator()),
      error: (_, _) =>
          AppErrorWidget(onTap: () => notifier.fetchEmployees(page: 1)),
    );
  }
}
