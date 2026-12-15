import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hcs/features/Home/Driver_Payment/presentation/pages/order_summary_page.dart';
import 'package:hcs/features/Home/Availability/presentation/controllers/availability_controller.dart';
import 'package:hcs/features/Home/Employees/presentation/controllers/employees_controller.dart';
import 'package:hcs/features/Home/Employees/presentation/utils/employees_strings.dart';
import 'package:hcs/src/manager/app_strings.dart';
import 'package:hcs/src/routing/app_router.gr.dart';
import 'package:hcs/src/shared_widgets/app_dialogs.dart';
import 'package:hcs/src/shared_widgets/custom_button.dart';

/// "Save" (Packages, assigns the selected employees to the remaining dates)
/// and "Next" buttons of the employees screen.
class EmployeesScreenBottomBar extends ConsumerWidget {
  const EmployeesScreenBottomBar({super.key});

  void _save(BuildContext context, WidgetRef ref) {
    final result = ref
        .read(employeesControllerProvider.notifier)
        .assignSelectedToRemainingVisits();

    if (result == null) {
      AppDialogs.notice(
        context,
        title: EmployeesStrings.noDatesAvailable.tr(),
        message: EmployeesStrings.reopenFilterToSelectDates.tr(),
      );
      return;
    }

    AppDialogs.notice(
      context,
      title: AppStrings.saved.tr(),
      message: result.missingVisits > 0
          ? EmployeesStrings.visitsAssignedRemaining.tr(
              namedArgs: {
                EmployeesStrings.assignedArg: '${result.assignedVisits}',
                EmployeesStrings.missingArg: '${result.missingVisits}',
              },
            )
          : EmployeesStrings.allVisitsAssigned.tr(),
    );
  }

  void _next(BuildContext context, WidgetRef ref, {required bool isDaily}) {
    if (isDaily) {
      context.pushRoute(DriverPaymentRoute());
      return;
    }

    final availability = ref.read(availabilityControllerProvider.notifier);
    if (availability.hasUnassignedVisits) {
      AppDialogs.notice(
        context,
        title: AppStrings.notice.tr(),
        message: EmployeesStrings.visitsNotAssigned.tr(
          namedArgs: {
            EmployeesStrings.missingArg: '${availability.missingVisits}',
          },
        ),
      );
      return;
    }

    final order = availability.buildOrderSummary();
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => OrderSummaryPage(order: order)),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hasSelected = ref.watch(
      employeesControllerProvider.select((s) => s.selectedEmployees.isNotEmpty),
    );
    final isDaily = ref.watch(
      availabilityControllerProvider.select((s) => s.isDailyService),
    );

    return Row(
      children: [
        if (hasSelected && !isDaily)
          Flexible(
            child: CustomButton(
              title: tr(context: context, AppStrings.save),
              onPressed: () => _save(context, ref),
            ),
          ),
        10.horizontalSpace,
        Flexible(
          child: CustomButton(
            title: tr(context: context, AppStrings.next),
            onPressed: !hasSelected && isDaily
                ? null
                : () => _next(context, ref, isDaily: isDaily),
          ),
        ),
      ],
    );
  }
}
