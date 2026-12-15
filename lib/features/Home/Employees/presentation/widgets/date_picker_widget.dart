import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hcs/features/Home/Availability/presentation/controllers/availability_controller.dart';
import 'package:hcs/features/Home/Availability/presentation/widgets/date_selection_widget.dart';
import 'package:hcs/features/Home/Employees/presentation/controllers/employees_controller.dart';
import 'package:hcs/features/Home/Employees/presentation/utils/employees_strings.dart';
import 'package:hcs/src/manager/app_strings.dart';
import 'package:hcs/src/shared_widgets/app_dialogs.dart';
import 'package:hcs/src/theme/app_colors.dart';
import 'package:hcs/src/theme/app_text_style.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

bool _isSameDay(DateTime a, DateTime b) =>
    a.year == b.year && a.month == b.month && a.day == b.day;

/// Packages: chips of the generated dates that are not assigned yet.
class DateSelectionWidget extends ConsumerWidget {
  const DateSelectionWidget({super.key});

  static const String _chipDateFormat = 'EEE, dd MMM';
  static const double _maxHeight = 300;
  static const double _spacing = 8;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final generated =
        ref.watch(
          availabilityControllerProvider.select((s) => s.generatedDates),
        ) ??
        [];
    final assigned =
        ref.watch(
          availabilityControllerProvider.select((s) => s.assignedDates),
        ) ??
        [];

    if (generated.isEmpty) {
      return Text(EmployeesStrings.noDatesGenerated.tr());
    }

    final remainingDates = ref
        .read(availabilityControllerProvider.notifier)
        .remainingVisits;
    if (remainingDates.isEmpty) {
      return Text(EmployeesStrings.noRemainingDates.tr());
    }

    return ConstrainedBox(
      constraints: const BoxConstraints(maxHeight: _maxHeight),
      child: Scrollbar(
        child: SingleChildScrollView(
          child: Wrap(
            spacing: _spacing,
            runSpacing: _spacing,
            children: remainingDates.map((date) {
              return Chip(
                label: Text(DateFormat(_chipDateFormat).format(date)),
                backgroundColor: AppColors.white,
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
                onDeleted: () {
                  final isAssigned = assigned.any((a) => _isSameDay(a, date));
                  if (isAssigned) {
                    AppDialogs.notice(
                      context,
                      title: EmployeesStrings.cannotRemove.tr(),
                      message: EmployeesStrings.dateAlreadyAssigned.tr(),
                    );
                    return;
                  }
                  ref
                      .read(availabilityControllerProvider.notifier)
                      .removeGeneratedDate(date);
                },
              );
            }).toList(),
          ),
        ),
      ),
    );
  }
}

/// Date input: a date field for On Call, a multi-select calendar for
/// Packages (assigned dates are shown but not selectable).
class DateSelectionCalendarWidget extends ConsumerStatefulWidget {
  const DateSelectionCalendarWidget({super.key});

  @override
  ConsumerState<DateSelectionCalendarWidget> createState() =>
      _DateSelectionCalendarWidgetState();
}

class _DateSelectionCalendarWidgetState
    extends ConsumerState<DateSelectionCalendarWidget> {
  static const String _apiDateFormat = 'yyyy-MM-dd';
  static const int _firstDayOfWeek = DateTime.monday;
  static const double _disabledOpacity = 0.4;

  final DateRangePickerController _controller = DateRangePickerController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final assigned =
        ref.watch(
          availabilityControllerProvider.select((s) => s.assignedDates),
        ) ??
        [];
    final generated =
        ref.watch(
          availabilityControllerProvider.select((s) => s.generatedDates),
        ) ??
        [];
    final employeesSelected = ref.watch(
      employeesControllerProvider.select((s) => s.selectedEmployees.isNotEmpty),
    );
    final selectedDate = ref.watch(
      availabilityControllerProvider.select((s) => s.selectedDate),
    );
    final isDaily = ref.watch(
      availabilityControllerProvider.select((s) => s.isDailyService),
    );

    if (isDaily) {
      return IgnorePointer(
        ignoring: employeesSelected,
        child: Opacity(
          opacity: employeesSelected ? _disabledOpacity : 1,
          child: DateFormField(
            initialDate: DateFormat(_apiDateFormat).tryParse(selectedDate),
            onDateSelected: (date) => ref
                .read(availabilityControllerProvider.notifier)
                .selectDate(DateFormat(_apiDateFormat).format(date)),
          ),
        ),
      );
    }

    final remaining = generated
        .where((d) => !assigned.any((a) => _isSameDay(a, d)))
        .toList();
    final initialSelected = [...assigned, ...remaining]..sort();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _controller.selectedDates = [...generated];
      if (!_sameDates(_controller.selectedDates, initialSelected)) {
        _controller.selectedDates = initialSelected;
      }
    });

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(context.tr(AppStrings.date), style: AppTextStyle.poppinsMedium16),
        16.verticalSpace,
        SfDateRangePicker(
          selectionMode: DateRangePickerSelectionMode.multiple,
          controller: _controller,
          enablePastDates: false,
          initialSelectedDates: initialSelected,
          showNavigationArrow: true,
          monthViewSettings: const DateRangePickerMonthViewSettings(
            firstDayOfWeek: _firstDayOfWeek,
          ),
          selectionColor: AppColors.primary,
          todayHighlightColor: AppColors.primary,
          backgroundColor: AppColors.white,
          headerStyle: const DateRangePickerHeaderStyle(
            backgroundColor: AppColors.disabledButtonBackground,
          ),
          selectableDayPredicate: (date) =>
              !assigned.any((a) => _isSameDay(a, date)),
          onSelectionChanged: (arg) {
            final value = arg.value;
            if (value is List<DateTime>) {
              ref
                  .read(availabilityControllerProvider.notifier)
                  .updateManualSelection(value);
            }
          },
        ),
      ],
    );
  }

  bool _sameDates(List<DateTime>? a, List<DateTime>? b) {
    if (a == null && b == null) return true;
    if (a == null || b == null || a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (!_isSameDay(a[i], b[i])) return false;
    }
    return true;
  }
}
