import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hcs/features/Home/Availability/presentation/controllers/availability_controller.dart';
import 'package:hcs/features/Home/Employees/presentation/controllers/employees_controller.dart';
import 'package:hcs/features/Home/Employees/presentation/widgets/employees_screen/employees_screen_bottom_bar.dart';
import 'package:hcs/features/Home/Employees/presentation/widgets/employees_screen/employees_screen_list.dart';
import 'package:hcs/features/Home/Employees/presentation/widgets/employees_screen/employees_screen_selected_employees.dart';
import 'package:hcs/features/Home/Employees/presentation/widgets/search_field.dart';
import 'package:hcs/features/Home/Employees/presentation/widgets/service_filter_sheet.dart';
import 'package:hcs/src/manager/app_strings.dart';
import 'package:hcs/src/shared_widgets/custom_appbar.dart';
import 'package:hcs/src/theme/app_colors.dart';
import 'package:hcs/src/theme/app_text_style.dart';

@RoutePage()
class EmployeesScreen extends ConsumerStatefulWidget {
  const EmployeesScreen({super.key});

  @override
  ConsumerState<EmployeesScreen> createState() => _EmployeesScreenState();
}

class _EmployeesScreenState extends ConsumerState<EmployeesScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      Future(
        () => ref.read(availabilityControllerProvider.notifier).fetchPackages(),
      );
      showServiceFilterSheet(context: context, firstTime: true);
    });
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (_, _) =>
          ref.read(availabilityControllerProvider.notifier).resetAllSelections(),
      child: Scaffold(
        appBar: CustomAppbar(
          hasBackArrow: true,
          actions: const [_EmployeesScreenFilterAction()],
        ),
        body: Padding(
          padding: EdgeInsets.only(left: 18.w, right: 18, top: 20),
          child: Column(
            children: [
              SearchField(
                onFieldSubmitted: (value) => ref
                    .read(employeesControllerProvider.notifier)
                    .searchEmployee(value),
              ),
              12.verticalSpace,
              const EmployeesScreenSelectedEmployees(),
              30.verticalSpace,
              Text(
                context.tr(AppStrings.employees),
                style: AppTextStyle.poppinsMedium16,
              ),
              24.verticalSpace,
              const EmployeesScreenList(),
            ],
          ),
        ),
        bottomNavigationBar: Padding(
          padding: EdgeInsets.fromLTRB(24.w, 8, 24.w, 16.h),
          child: const EmployeesScreenBottomBar(),
        ),
      ),
    );
  }
}

/// App bar "Filter" action: clears the selected days and reopens the sheet.
class _EmployeesScreenFilterAction extends ConsumerWidget {
  const _EmployeesScreenFilterAction();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return GestureDetector(
      onTap: () {
        ref
            .read(availabilityControllerProvider.notifier)
            .resetSelectionsOnFilterChange();
        showServiceFilterSheet(context: context, firstTime: false);
      },
      child: Row(
        children: [
          const Icon(Icons.filter_alt_sharp, color: AppColors.primary),
          6.horizontalSpace,
          Text(
            AppStrings.filter.tr(),
            style: AppTextStyle.poppinsBold16.copyWith(
              color: AppColors.primary,
            ),
          ),
        ],
      ),
    );
  }
}

class SelectedEmployeeCard extends StatelessWidget {
  final String name;
  final void Function() onTap;
  const SelectedEmployeeCard({
    super.key,
    required this.name,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 4.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.r),
        color: AppColors.unSelectedGrey,
        border: Border.all(color: AppColors.primary),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(name, style: AppTextStyle.poppinsRegular16),
          8.horizontalSpace,
          GestureDetector(
            onTap: onTap,
            child: const Icon(Icons.remove, color: AppColors.blackText),
          ),
        ],
      ),
    );
  }
}
