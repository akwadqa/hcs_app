import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hcs/features/Home/Availability/presentation/controllers/availability_controller.dart';
import 'package:hcs/features/Home/Availability/presentation/utils/overtime_hours.dart';
import 'package:hcs/features/Home/Availability/presentation/widgets/days_selctions_chips.dart';
import 'package:hcs/features/Home/Availability/presentation/widgets/packages_dropdown.dart';
import 'package:hcs/features/Home/Availability/presentation/widgets/shift_type_chips.dart';
import 'package:hcs/features/Home/Employees/presentation/controllers/employees_controller.dart';
import 'package:hcs/features/Home/Employees/presentation/widgets/date_picker_widget.dart';
import 'package:hcs/features/Home/Employees/presentation/widgets/service_category.dart';
import 'package:hcs/src/enums/service_type.dart';
import 'package:hcs/src/manager/app_strings.dart';
import 'package:hcs/src/shared_widgets/app_dialogs.dart';
import 'package:hcs/src/shared_widgets/custom_button.dart';
import 'package:hcs/src/theme/app_colors.dart';
import 'package:hcs/src/theme/app_text_style.dart';

const double _disabledOpacity = 0.4;

/// Filter bottom sheet of the employees screen: service category, package
/// (Packages only), shift, week days and dates.
class ServiceFilterSheet extends ConsumerWidget {
  final bool firstTime;
  const ServiceFilterSheet({super.key, required this.firstTime});

  static const double _height = 800;
  static const double _radius = 20;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDaily = ref.watch(
      availabilityControllerProvider.select((s) => s.isDailyService),
    );
    final selectedServiceType = ref.watch(
      availabilityControllerProvider.select((s) => s.selectedServiceType),
    );
    final isPackagesService = ref.watch(
      availabilityControllerProvider.select(
        (s) =>
            ServiceType.fromApiValue(
              s.selectedServiceType ?? ServiceType.onCall.apiValue,
            ) ==
            ServiceType.packages,
      ),
    );

    return SizedBox(
      height: _height,
      width: double.infinity,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 30),
        decoration: const BoxDecoration(
          borderRadius: BorderRadius.vertical(top: Radius.circular(_radius)),
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _ServiceFilterSheetHeader(showClose: !firstTime),
              24.verticalSpace,
              Text(
                context.tr(AppStrings.serviceCategory),
                style: AppTextStyle.poppinsMedium16,
              ),
              16.verticalSpace,
              ServiceCategoryChips(selectedChip: selectedServiceType ?? ''),
              24.verticalSpace,
              if (isPackagesService) const _ServiceFilterSheetPackages(),
              20.verticalSpace,
              _DisabledWhenEmployeesSelected(
                enabled: !isDaily,
                child: const ShiftTypeChips(),
              ),
              24.verticalSpace,
              if (!isDaily) const DaysSelectionChips(),
              20.verticalSpace,
              if (!isDaily) const DateSelectionWidget(),
              20.verticalSpace,
              _DisabledWhenEmployeesSelected(
                enabled: !isDaily,
                child: const DateSelectionCalendarWidget(),
              ),
              24.verticalSpace,
              Padding(
                padding: EdgeInsets.symmetric(vertical: 18.h, horizontal: 22.w),
                child: const _ServiceFilterSheetSubmitButton(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ServiceFilterSheetHeader extends StatelessWidget {
  const _ServiceFilterSheetHeader({required this.showClose});

  final bool showClose;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          '${AppStrings.filter.tr()}:',
          style: AppTextStyle.poppinsBold16.copyWith(color: AppColors.primary),
        ),
        if (showClose) ...[
          const Spacer(),
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: const Icon(Icons.close, color: AppColors.primary),
          ),
        ],
      ],
    );
  }
}

/// Packages dropdown, locked once employees are assigned to dates.
class _ServiceFilterSheetPackages extends ConsumerWidget {
  const _ServiceFilterSheetPackages();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final packages = ref.watch(
      availabilityControllerProvider.select((s) => s.packages),
    );
    final selectedPackage = ref.watch(
      availabilityControllerProvider.select((s) => s.selectedPackage),
    );
    final hasAssignedEmployees = ref.watch(
      availabilityControllerProvider.select(
        (s) => s.assignedEmployeesPerDate?.isNotEmpty ?? false,
      ),
    );

    return IgnorePointer(
      ignoring: hasAssignedEmployees,
      child: Opacity(
        opacity: hasAssignedEmployees ? _disabledOpacity : 1,
        child: PackagesDropdown(
          items: packages,
          selectedPackage: selectedPackage,
          onSelected: (package) => ref
              .read(availabilityControllerProvider.notifier)
              .selectPackage(package),
        ),
      ),
    );
  }
}

/// Disables [child] while employees are selected, unless [enabled].
class _DisabledWhenEmployeesSelected extends ConsumerWidget {
  const _DisabledWhenEmployeesSelected({
    required this.enabled,
    required this.child,
  });

  final bool enabled;
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hasSelected = ref.watch(
      employeesControllerProvider.select((s) => s.selectedEmployees.isNotEmpty),
    );
    final disabled = !enabled && hasSelected;
    return IgnorePointer(
      ignoring: disabled,
      child: Opacity(opacity: disabled ? _disabledOpacity : 1, child: child),
    );
  }
}

/// "Check availability" (On Call, Overtime) / "Next" (Packages): loads the employees
/// and closes the sheet. Disabled for Overtime while the hours are invalid.
class _ServiceFilterSheetSubmitButton extends ConsumerWidget {
  const _ServiceFilterSheetSubmitButton();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isOvertime = ref.watch(
      availabilityControllerProvider.select((s) => s.isOvertimeService),
    );
    final selectedShift = ref.watch(
      availabilityControllerProvider.select((s) => s.selectedShiftType),
    );
    final hasValidOvertimeHours = ref.watch(
      employeesControllerProvider.select(
        (s) => OvertimeHours.isValid(
          shift: selectedShift,
          entered: s.overtimeHours,
        ),
      ),
    );
    final isPackagesService = ref.watch(
      availabilityControllerProvider.select(
        (s) =>
            ServiceType.fromApiValue(s.selectedServiceType ?? '') ==
            ServiceType.packages,
      ),
    );

    return CustomButton(
      title: tr(
        context: context,
        isPackagesService ? AppStrings.next : AppStrings.checkAvailability,
      ),
      onPressed: isOvertime && !hasValidOvertimeHours
          ? null
          : () {
              ref
                  .read(employeesControllerProvider.notifier)
                  .fetchEmployees(page: 1);
              Navigator.of(context).pop();
            },
    );
  }
}

Future<void> showServiceFilterSheet({
  required BuildContext context,
  required bool firstTime,
}) {
  const sheetRadius = 20.0;
  const heightFactor = 0.8;
  const animationDuration = Duration(milliseconds: 500);

  return showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    isDismissible: !firstTime,
    backgroundColor: AppColors.scaffoldColor,
    enableDrag: !firstTime,
    useSafeArea: true,
    sheetAnimationStyle: const AnimationStyle(
      curve: Curves.easeInOutBack,
      duration: animationDuration,
    ),
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(sheetRadius)),
    ),
    builder: (context) => FractionallySizedBox(
      heightFactor: heightFactor,
      child: ServiceFilterSheet(firstTime: firstTime),
    ),
  );
}

void showInfoDialog({required BuildContext context, required String message}) {
  AppDialogs.notice(context, title: AppStrings.notice.tr(), message: message);
}
